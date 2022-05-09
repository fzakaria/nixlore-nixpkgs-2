From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] waylandpp: 0.2.10 -> 1.0.0
Date: Mon, 09 May 2022 13:05:10 +0000
Message-ID: <172097.rc867990268@nixpkgs.nixlore.dev>
In-Reply-To: <172097.patch.bdfd36679c00@nixpkgs.nixlore.dev>
References: <172097@nixpkgs.nixlore.dev> <172097.patch.bdfd36679c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172097#discussion_r867990268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/waylandpp/default.nix b/pkgs/development/libraries/waylandpp/default.nix
> @@ -14,16 +15,15 @@
>  
>  assert docSupport -> doxygen != null;

```suggestion
```
Those are no longer required and an artifact from before callPackage. Also please drop ``? null`` from inputs.
