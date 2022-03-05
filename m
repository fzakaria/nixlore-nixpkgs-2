From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 15:41:10 +0000
Message-ID: <162624.rc820117487@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.64225de6ffa7@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.64225de6ffa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820117487
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9312,6 +9316,10 @@ in {
>  
>    socketio-client = callPackage ../development/python-modules/socketio-client { };
>  
> +  social-auth-core = self.callPackage ../development/python-modules/social-auth-core { };
> +
> +  social-auth-app-django = self.callPackage ../development/python-modules/social-auth-app-django { };

```suggestion
  social-auth-core = callPackage ../development/python-modules/social-auth-core { };

  social-auth-app-django = callPackage ../development/python-modules/social-auth-app-django { };
```
