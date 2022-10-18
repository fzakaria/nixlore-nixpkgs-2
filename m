From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deheader: init at 1.8
Date: Tue, 18 Oct 2022 15:45:20 +0000
Message-ID: <188442.rc998415949@nixpkgs.nixlore.dev>
In-Reply-To: <188442.patch.c5e6503128c1@nixpkgs.nixlore.dev>
References: <188442@nixpkgs.nixlore.dev> <188442.patch.c5e6503128c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188442#discussion_r998415949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/deheader/default.nix b/pkgs/development/tools/misc/deheader/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    changelog = "https://gitlab.com/esr/deheader/-/blob/master/NEWS.adoc";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ kaction ];
> +
> +    # Single-file python3 script is probably unix-portable, but I am not
> +    # interested in dealing with anything but linux; feel free to add yourself
> +    # as another maintainer if you are. ~kaction, 2022-08-25
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
```
well, that is not how it works but feel free to tell people on darwin that you don't have a darwin and don't know how to fix it.
