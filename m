From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-template: 0.19.4 -> 0.25.1
Date: Sun, 03 Jan 2021 21:47:32 +0000
Message-ID: <108329.rc551058419@nixpkgs.nixlore.dev>
In-Reply-To: <108329.patch.db26dfa8719f@nixpkgs.nixlore.dev>
References: <108329@nixpkgs.nixlore.dev> <108329.patch.db26dfa8719f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108329#discussion_r551058419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/consul-template/default.nix b/pkgs/tools/system/consul-template/default.nix
> @@ -1,24 +1,28 @@
> [...]
>    rev = "v${version}";
>  
> -  goPackagePath = "github.com/hashicorp/consul-template";
> -
>    src = fetchFromGitHub {
>      inherit rev;
>      owner = "hashicorp";
>      repo = "consul-template";

```suggestion
    repo = "consul-template";
    rev = "v${version}";
```
