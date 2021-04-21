From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasquatch: 4.3 -> 4.4
Date: Wed, 21 Apr 2021 00:41:45 +0000
Message-ID: <119996.rc617125166@nixpkgs.nixlore.dev>
In-Reply-To: <119996.patch.e319d520dda1@nixpkgs.nixlore.dev>
References: <119996@nixpkgs.nixlore.dev> <119996.patch.e319d520dda1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119996#discussion_r617125166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -1,34 +1,45 @@
> [...]
> -  patch = fetchFromGitHub {
> -    owner = "devttys0";
> -    repo = "sasquatch";
> -    rev = "3e0cc40fc6dbe32bd3a5e6c553b3320d5d91ceed";
> -    sha256 = "19lhndjv7v9w6nmszry63zh5rqii9v7wvsbpc2n6q606hyz955g2";
> -  } + "/patches/patch0.txt";
> +  patch = fetchFromGitHub
> +    {

```suggestion
  patch = fetchFromGitHub {
```
