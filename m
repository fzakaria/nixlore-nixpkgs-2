From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holochain-launcher: init at 0.6.0
Date: Fri, 26 Aug 2022 12:39:48 +0000
Message-ID: <188265.rc956000925@nixpkgs.nixlore.dev>
In-Reply-To: <188265.patch.11f978d53355@nixpkgs.nixlore.dev>
References: <188265@nixpkgs.nixlore.dev> <188265.patch.11f978d53355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188265#discussion_r956000925
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7063,6 +7063,8 @@ with pkgs;
>  
>    hockeypuck-web = callPackage ../servers/hockeypuck/web.nix { };
>  
> +  holochain-launcher-bin = callPackage ../applications/misc/holochain-launcher-bin { };

```suggestion
  holochain-launcher = callPackage ../applications/misc/holochain-launcher { };
```

Please rename the directory to `holochain-launcher`
