From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textpieces: init at 2.3.3
Date: Thu, 04 Nov 2021 04:31:16 +0000
Message-ID: <144574.rc742533174@nixpkgs.nixlore.dev>
In-Reply-To: <144574.patch.99f1599c2e64@nixpkgs.nixlore.dev>
References: <144574@nixpkgs.nixlore.dev> <144574.patch.99f1599c2e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144574#discussion_r742533174
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9883,6 +9883,8 @@ with pkgs;
>  
>    textadept11 = callPackage ../applications/editors/textadept/11 { };
>  
> +  textpieces = callPackage ../applications/misc/textpieces { };

```suggestion
textpieces = callPackage ../applications/misc/textpieces { };
```
