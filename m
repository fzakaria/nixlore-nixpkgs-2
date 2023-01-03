From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: (fix) use runtimeShell to call updatestartuptty
Date: Tue, 03 Jan 2023 14:36:14 +0000
Message-ID: <207887.rc1060645495@nixpkgs.nixlore.dev>
In-Reply-To: <207887.patch.9cc1e97f615b@nixpkgs.nixlore.dev>
References: <207887@nixpkgs.nixlore.dev> <207887.patch.9cc1e97f615b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207887#discussion_r1060645495
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -154,3 +154,4 @@ in
>    # uses attributes of the linked package
>    meta.buildDocsInSandbox = false;
>  }
> +

```suggestion
```
