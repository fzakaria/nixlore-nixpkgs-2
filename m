From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj430w-cupswrapper: init at 3.0.0-1
Date: Mon, 17 May 2021 12:37:42 +0000
Message-ID: <123305.rc633492357@nixpkgs.nixlore.dev>
In-Reply-To: <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
References: <123305@nixpkgs.nixlore.dev> <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123305#discussion_r633492357
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    homepage = "http://www.brother.com/";
> +    description = "Brother MFC-J430W CUPS wrapper driver";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.linux;
> +    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj430w_all&os=128&autolayerclose=1";
> +    maintainers = with lib.maintainers; [ svavs ];
> +  };
> +}

```suggestion
  meta = with lib; {
    homepage = "http://www.brother.com/";
    description = "Brother MFC-J430W CUPS wrapper driver";
    license = licenses.gpl2Only;
    platforms = platforms.linux;
    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj430w_all&os=128&autolayerclose=1";
    maintainers = with maintainers; [ svavs ];
  };
}
```
Similarly for the other file, if you end up doing this
