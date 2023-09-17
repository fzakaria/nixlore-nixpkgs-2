From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashprint: init at 5.7.1
Date: Sun, 17 Sep 2023 00:02:55 +0000
Message-ID: <254428.rc1328022732@nixpkgs.nixlore.dev>
In-Reply-To: <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
References: <254428@nixpkgs.nixlore.dev> <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254428#discussion_r1328022732
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "Slicer for the FlashForge 3D printers";
> +    homepage = "https://www.flashforge.com/";
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.ianliu ];
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = [ sourceTypes.binaryNativeCode ];
> +  };
> +}

```suggestion
})
```
