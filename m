From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:03:31 +0000
Message-ID: <177530.rc913670076@nixpkgs.nixlore.dev>
In-Reply-To: <177530.patch.ea0e64b11c45@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.patch.ea0e64b11c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913670076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9649,6 +9665,8 @@ in {
>  
>    sip = callPackage ../development/python-modules/sip { };
>  
> +  sip-pyqt6 = callPackage ../development/python-modules/sip/sip-pyqt6.nix { };

```suggestion
  sip-pyqt6 = callPackage ../development/python-modules/sip/pyqt6.nix { };
```
