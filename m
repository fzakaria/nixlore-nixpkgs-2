From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmh: init at 1.7.1
Date: Thu, 05 Jan 2023 00:22:59 +0000
Message-ID: <208848.rc1061989464@nixpkgs.nixlore.dev>
In-Reply-To: <208848.patch.26ecc0c359f6@nixpkgs.nixlore.dev>
References: <208848@nixpkgs.nixlore.dev> <208848.patch.26ecc0c359f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208848#discussion_r1061989464
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nmh/default.nix b/pkgs/tools/networking/nmh/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, readline
> +, runtimeShell
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +
> +  pname = "nmh";
> +  version = "1.7.1";

```suggestion
  pname = "nmh";
  version = "1.7.1";

```
