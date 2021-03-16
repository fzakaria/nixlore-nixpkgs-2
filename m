From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libplctag: init at v2.3.5
Date: Tue, 16 Mar 2021 21:38:58 +0000
Message-ID: <116552.rc595559065@nixpkgs.nixlore.dev>
In-Reply-To: <116552.patch.e1f5932aac0e@nixpkgs.nixlore.dev>
References: <116552@nixpkgs.nixlore.dev> <116552.patch.e1f5932aac0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116552#discussion_r595559065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libplctag/default.nix b/pkgs/development/libraries/libplctag/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "16azdxyl82js17xcav7v23zvi64w72181wylj489zim9x5h5sxsr";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/libplctag/libplctag";
> +    description = "Library that uses EtherNet/IP or Modbus TCP to read and write tags in PLCs";
> +    license = [ licenses.lgpl2Plus licenses.mpl20 ];
> +    maintainers = [ maintainers.petterstorvik ];

```suggestion
    maintainers = with maintainers; [ petterstorvik ];
```
