From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 4.2.2 -> 5.1.2
Date: Wed, 04 Jan 2023 18:14:18 +0000
Message-ID: <180653.rc1061761525@nixpkgs.nixlore.dev>
In-Reply-To: <180653@nixpkgs.nixlore.dev>
References: <180653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180653#discussion_r1061761525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/zeek/broker/caf-incubator.nix b/pkgs/applications/networking/ids/zeek/broker/caf-incubator.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, caf
> +, openssl
> +}:
> +stdenv.mkDerivation {
> +  pname = "caf-incubator";
> +  version = "2022-09-11-zeek";

```suggestion
  version = "unstable-2022-09-11";
```
