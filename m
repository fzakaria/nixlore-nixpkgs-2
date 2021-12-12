From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flannel: 0.13.0 -> 0.15.1
Date: Sun, 12 Dec 2021 02:06:03 +0000
Message-ID: <149437.rc767213188@nixpkgs.nixlore.dev>
In-Reply-To: <149437.patch.d3a2341da0c3@nixpkgs.nixlore.dev>
References: <149437@nixpkgs.nixlore.dev> <149437.patch.d3a2341da0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149437#discussion_r767213188
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/flannel/default.nix b/pkgs/tools/networking/flannel/default.nix
> @@ -1,26 +1,31 @@
> [...]
>    rev = "v${version}";
>  
> -  goPackagePath = "github.com/coreos/flannel";
> +  vendorSha256 = null;
>  
>    src = fetchFromGitHub {
>      inherit rev;
>      owner = "coreos";

```suggestion
    owner = "flannel-io";
```
