From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galaxy-buds-client: init at 4.5.2
Date: Fri, 14 Oct 2022 15:39:26 +0000
Message-ID: <195991.rc995895180@nixpkgs.nixlore.dev>
In-Reply-To: <195991@nixpkgs.nixlore.dev>
References: <195991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195991#discussion_r995895180
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/galaxybudsclient/default.nix b/pkgs/applications/audio/galaxybudsclient/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = [
> +    stdenv.cc.cc.lib
> +    fontconfig
> +  ];
> +
> +  runtimeDeps = [

Ah. I see why my PR didn't work now.
How did you ascertain which packages to add to this?
