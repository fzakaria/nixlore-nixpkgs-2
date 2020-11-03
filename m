From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klog: init at 1.3.2
Date: Tue, 03 Nov 2020 23:11:42 +0000
Message-ID: <102669.rc517009521@nixpkgs.nixlore.dev>
In-Reply-To: <102669.patch.0a15ad3eb932@nixpkgs.nixlore.dev>
References: <102669@nixpkgs.nixlore.dev> <102669.patch.0a15ad3eb932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102669#discussion_r517009521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/klog/default.nix b/pkgs/applications/radio/klog/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    longDescription = ''
> +      KLog provides QSO management, useful QSL management DX-Cluster client, DXCC management,
> +      ClubLog integration, WSJT-X, DX-Marathon support and much more.
> +      '';
> +    homepage = "https://www.klog.xyz/";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.pulsation ];

```suggestion
    maintainers = with maintainers; [ pulsation ];
```
