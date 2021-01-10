From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcem: init at 17
Date: Sun, 10 Jan 2021 06:45:18 +0000
Message-ID: <108907.rc554520802@nixpkgs.nixlore.dev>
In-Reply-To: <108907.patch.f34f9aa38fe3@nixpkgs.nixlore.dev>
References: <108907@nixpkgs.nixlore.dev> <108907.patch.f34f9aa38fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108907#discussion_r554520802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28560,6 +28560,8 @@ in
>  
>    OSCAR = qt5.callPackage ../applications/misc/OSCAR { };
>  
> +  pcem = callPackage ../misc/emulators/pcem {};

```suggestion
  pcem = callPackage ../misc/emulators/pcem { };
```
