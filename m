From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wsdd: init at 0.6.2
Date: Sat, 21 Nov 2020 21:22:06 +0000
Message-ID: <104520.rc528244274@nixpkgs.nixlore.dev>
In-Reply-To: <104520.patch.0aa34a03d000@nixpkgs.nixlore.dev>
References: <104520@nixpkgs.nixlore.dev> <104520.patch.0aa34a03d000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104520#discussion_r528244274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wsdd/default.nix b/pkgs/servers/wsdd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = with stdenv.lib; {
> +    homepage    = "https://github.com/christgau/wsdd";
> +    description = "A Web Service Discovery (WSD) host daemon for SMB/Samba.";
> +    maintainers = with maintainers; [ izorkin ];
> +    license     = licenses.mit;
> +    platforms   = platforms.all;
> +  };
> +

```suggestion
    homepage = "https://github.com/christgau/wsdd";
    description = "A Web Service Discovery (WSD) host daemon for SMB/Samba";
    maintainers = with maintainers; [ izorkin ];
    license = licenses.mit;
    platforms = platforms.all;
  };
```
