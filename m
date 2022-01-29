From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garble: Update to v0.5.1 and go1.17
Date: Sat, 29 Jan 2022 07:02:17 +0000
Message-ID: <157228.rc795012134@nixpkgs.nixlore.dev>
In-Reply-To: <157228.patch.a274ccc54905@nixpkgs.nixlore.dev>
References: <157228@nixpkgs.nixlore.dev> <157228.patch.a274ccc54905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157228#discussion_r795012134
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/garble.nix b/pkgs/build-support/go/garble.nix
> @@ -2,25 +2,25 @@
> [...]
>  , fetchFromGitHub
>  , lib
> +, git
>  }:
>  buildGoModule rec {
>    pname = "garble";
> -  version = "20200107";
> +  version = "v0.5.1";

```suggestion
  version = "0.5.1";
```
