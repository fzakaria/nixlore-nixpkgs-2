From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlaunch: init at 1.3.13
Date: Sun, 24 Jul 2022 10:00:27 +0000
Message-ID: <139411.rc928230895@nixpkgs.nixlore.dev>
In-Reply-To: <139411.patch.5cea73ae0d14@nixpkgs.nixlore.dev>
References: <139411@nixpkgs.nixlore.dev> <139411.patch.5cea73ae0d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139411#discussion_r928230895
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2824,6 +2824,16 @@
> [...]
>    };
> +  danc86 = {
> +    name = "Dan Callaghan";
> +    email = "djc@djc.id.au";
> +    github = "danc86";
> +    githubId = 398575;
> +    keys = [{
> +      longkeyid = "rsa4096/0x26B5AA2FDAF2F30A";

```suggestion
```

this seems to be causing ofborg eval errors
