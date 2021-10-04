From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] velero: 1.6.3 -> 1.7.0
Date: Mon, 04 Oct 2021 11:49:17 +0000
Message-ID: <140434.rc721286856@nixpkgs.nixlore.dev>
In-Reply-To: <140434.patch.a0d0b2bef25b@nixpkgs.nixlore.dev>
References: <140434@nixpkgs.nixlore.dev> <140434.patch.a0d0b2bef25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140434#discussion_r721286856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/velero/default.nix b/pkgs/applications/networking/cluster/velero/default.nix
> @@ -3,15 +3,15 @@
> [...]
> +  version = "1.7.0";
> +  commit = "9e52260568430ecb77ac38a677ce74267a8c2176";
>  
>  
>    src = fetchFromGitHub {
>      rev = "v${version}";
>      owner = "vmware-tanzu";
>      repo = "velero";

```suggestion
    owner = "vmware-tanzu";
    repo = "velero";
    rev = "v${version}";
```
