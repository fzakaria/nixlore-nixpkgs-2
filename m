From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 9.1.2 -> 9.2
Date: Sat, 14 Nov 2020 12:02:12 +0000
Message-ID: <103750.rc523412372@nixpkgs.nixlore.dev>
In-Reply-To: <103750.patch.80ceb60cb16d@nixpkgs.nixlore.dev>
References: <103750@nixpkgs.nixlore.dev> <103750.patch.80ceb60cb16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103750#discussion_r523412372
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -16,11 +16,11 @@
> [...]
>  
> -  name = "ghidra-9.1.2";
> +  name = "ghidra-9.2";
>  
>    src = fetchzip {
> -    url = "https://ghidra-sre.org/ghidra_9.1.2_PUBLIC_20200212.zip";
> -    sha256 = "0j48pijypg44bw06azbrgfqjkigb13ljfdxib70sxwyqia3vkbbm";
> +    url = "https://www.ghidra-sre.org/ghidra_9.2_PUBLIC_20201113.zip";

```suggestion
    url = "https://www.ghidra-sre.org/ghidra_${version}_PUBLIC_${versiondate}.zip";
```
