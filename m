From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hosts-bl: init at 0-unstable-2024-11-17
Date: Tue, 29 Oct 2024 17:34:25 +0000
Message-ID: <245669.rc1821282478@nixpkgs.nixlore.dev>
In-Reply-To: <245669@nixpkgs.nixlore.dev>
References: <245669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245669#discussion_r1821282478
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hosts-bl/default.nix b/pkgs/tools/networking/hosts-bl/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "ScriptTiger";
> +    repo = pname;
> +    rev = "b8efebe4748ccd043eccc3df37725a16338451de";
> +    sha256 = "sha256-iBNsn9iM/6SuDWJTrEUDEYp1KdH/Ca2ibx1q4loN7Zo=";
> +  };
> +
> +  meta = {
> +    description = "Simple tool to handle hosts file black lists";

Please add:
homepage = "https://github.com/ScriptTiger/Hosts-BL"
mainProgram = "Hosts-BL"
