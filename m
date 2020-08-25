From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginkgo: init at 1.14.0
Date: Tue, 25 Aug 2020 10:55:18 +0000
Message-ID: <96264.rc476358815@nixpkgs.nixlore.dev>
In-Reply-To: <96264.patch.f5a35eaea432@nixpkgs.nixlore.dev>
References: <96264@nixpkgs.nixlore.dev> <96264.patch.f5a35eaea432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96264#discussion_r476358815
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ginkgo/default.nix b/pkgs/development/tools/ginkgo/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, go, buildGoModule, fetchFromGitHub }:

One nit, otherwise lgtm.

```suggestion
{ stdenv, buildGoModule, fetchFromGitHub }:
```
