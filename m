From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linx-server: init at unstable-2021-12-24
Date: Sun, 27 Nov 2022 23:09:02 +0000
Message-ID: <202978.rc1033026777@nixpkgs.nixlore.dev>
In-Reply-To: <202978.patch.80d9e24cbf15@nixpkgs.nixlore.dev>
References: <202978@nixpkgs.nixlore.dev> <202978.patch.80d9e24cbf15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202978#discussion_r1033026777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/linx-server/default.nix b/pkgs/servers/web-apps/linx-server/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-h84s8mo3Walp/VknHI2RR0qjJLjJwfdJ0Nw2hOMIOwM=";
> +  };
> +
> +  vendorHash = "sha256-/N3AXrPyENp3li4X86LNXsfBYbjJulk+0EAyogPNIpc=";
> +
> +  nativeBuildInputs = [ go-rice ];
> +
> +  postPatch = "rice embed-go";

```suggestion
  preBuild = "rice embed-go";
```

this is not really related to patching
