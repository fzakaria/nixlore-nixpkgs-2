From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jstest-gtk: init at master
Date: Tue, 09 Feb 2021 00:22:22 +0000
Message-ID: <103687.rc572471070@nixpkgs.nixlore.dev>
In-Reply-To: <103687.patch.307d94e0e03c@nixpkgs.nixlore.dev>
References: <103687@nixpkgs.nixlore.dev> <103687.patch.307d94e0e03c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103687#discussion_r572471070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jstest-gtk/default.nix b/pkgs/tools/misc/jstest-gtk/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    '';
> +    homepage = "https://jstest-gtk.gitlab.io/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ wucke13 ];
> +    platforms = platforms.linux;
> +  };
> +
> +}

```suggestion
  };
}
```
