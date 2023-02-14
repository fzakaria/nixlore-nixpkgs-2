From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c64-debugger: init at 0.64.58.6
Date: Tue, 14 Feb 2023 11:47:24 +0000
Message-ID: <216123.rc1105697851@nixpkgs.nixlore.dev>
In-Reply-To: <216123.rc1104564167@nixpkgs.nixlore.dev>
References: <216123@nixpkgs.nixlore.dev> <216123.rc1104564167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216123#discussion_r1105697851
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/c64-debugger/default.nix b/pkgs/applications/emulators/c64-debugger/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  name = "c64-debugger";
> +  version = "0.64.58.6";
> +
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/c64-debugger/code";
> +    rev = "f97772e3f5c8b4fa99e8ed212ed1c4cb1e2389f1";

I found the mirror as well, but thought the original repo would be a better/safer option to use, despite the lack of tagged versions.
