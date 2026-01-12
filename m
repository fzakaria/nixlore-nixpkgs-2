From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 12 Jan 2026 08:33:04 +0000
Message-ID: <216245.rc2681275442@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.6f3c7db34650@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.6f3c7db34650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2681275442
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-enable-ir-emitter/package.nix b/pkgs/by-name/li/linux-enable-ir-emitter/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "linux-enable-ir-emitter";
> +  version = "6.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "EmixamPP";
> +    repo = "linux-enable-ir-emitter";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
