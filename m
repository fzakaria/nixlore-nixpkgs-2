From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle-dl: init at 2.1.2.5
Date: Wed, 31 Mar 2021 00:30:12 +0000
Message-ID: <118087.rc604516033@nixpkgs.nixlore.dev>
In-Reply-To: <118087.patch.9a65c61b0394@nixpkgs.nixlore.dev>
References: <118087@nixpkgs.nixlore.dev> <118087.patch.9a65c61b0394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118087#discussion_r604516033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2726,6 +2726,8 @@ in
>  
>    monsoon = callPackage ../tools/security/monsoon {};
>  
> +  moodle-dl = callPackage ../tools/networking/moodle-dl {};

```suggestion
  moodle-dl = callPackage ../tools/networking/moodle-dl { };
```
