From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloat: init at unstable-2022-03-31
Date: Fri, 15 Apr 2022 11:14:19 +0000
Message-ID: <162082.rc851217356@nixpkgs.nixlore.dev>
In-Reply-To: <162082.rc820148661@nixpkgs.nixlore.dev>
References: <162082@nixpkgs.nixlore.dev> <162082.rc820148661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162082#discussion_r851217356
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bloat/default.nix b/pkgs/servers/bloat/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +buildGoModule {
> +  pname = "bloat";
> +  version = "unstable-2022-02-11";
> +
> +  src = fetchgit {
> +    url = "git://git.freesoftwareextremist.com/bloat";

I mean pushing to it
