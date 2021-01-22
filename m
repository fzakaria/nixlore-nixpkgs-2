From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto-java: init at 0.1.5
Date: Fri, 22 Jan 2021 00:16:51 +0000
Message-ID: <110401.rc562282277@nixpkgs.nixlore.dev>
In-Reply-To: <110401.patch.a5ae1361ff92@nixpkgs.nixlore.dev>
References: <110401@nixpkgs.nixlore.dev> <110401.patch.a5ae1361ff92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110401#discussion_r562282277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/capnproto-java/default.nix b/pkgs/development/tools/capnproto-java/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "capnproto";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256:1512x70xa6mlg9dmr84r8xbf0jzysjal51ivhhh2ppl97yiqjgls";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

Please add a comment why we want this.
