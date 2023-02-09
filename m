From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scholarly: init at 1.7.11
Date: Thu, 09 Feb 2023 18:00:10 +0000
Message-ID: <213052.rc1101840691@nixpkgs.nixlore.dev>
In-Reply-To: <213052.patch.5756626e165a@nixpkgs.nixlore.dev>
References: <213052@nixpkgs.nixlore.dev> <213052.patch.5756626e165a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213052#discussion_r1101840691
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10211,6 +10211,8 @@ self: super: with self; {
>  
>    schiene = callPackage ../development/python-modules/schiene { };
>  
> +  scholarly = callPackage ../development/python-modules/schorlarly { };

```suggestion
  scholarly = callPackage ../development/python-modules/scholarly { };
```

Typo causing eval fail
