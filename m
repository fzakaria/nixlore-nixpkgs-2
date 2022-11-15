From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-keepassxc: init at 0.10.1
Date: Tue, 15 Nov 2022 22:38:00 +0000
Message-ID: <198774.rc1023325684@nixpkgs.nixlore.dev>
In-Reply-To: <198774.patch.626e0a13a326@nixpkgs.nixlore.dev>
References: <198774@nixpkgs.nixlore.dev> <198774.patch.626e0a13a326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198774#discussion_r1023325684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6995,6 +6995,8 @@ with pkgs;
>  
>    git-credential-1password = callPackage ../applications/version-management/git-and-tools/git-credential-1password { };
>  
> +  git-credential-keepassxc = callPackage ../applications/version-management/git-and-tools/git-credential-keepassxc { };

```suggestion
  git-credential-keepassxc = callPackage ../applications/version-management/git-and-tools/git-credential-keepassxc {
    inherit (darwin.apple_sdk.frameworks) DiskArbitration;
  };
```
