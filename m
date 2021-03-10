From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: disable flaky test
Date: Wed, 10 Mar 2021 23:44:01 +0000
Message-ID: <115847.rc591959661@nixpkgs.nixlore.dev>
In-Reply-To: <115847.patch.2fc41e7e9ec2@nixpkgs.nixlore.dev>
References: <115847@nixpkgs.nixlore.dev> <115847.patch.2fc41e7e9ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115847#discussion_r591959661
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -311,6 +311,9 @@ stdenv.mkDerivation {
>      # Tested to fail: 2.18.0
>      disable_test t9902-completion "sourcing the completion script clears cached --options"
>  
> +    # flaky test which does fails when manually building

```suggestion
    # Flaky tests:
```

In case we add future tests and "manually building" doesn't make sense for me (there's kinda only one way to build stuff).
