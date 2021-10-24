From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-rss-plugin-feediron: init at 1.32
Date: Sun, 24 Oct 2021 14:00:14 +0000
Message-ID: <142277.rc735123309@nixpkgs.nixlore.dev>
In-Reply-To: <142277.patch.49189584e78a@nixpkgs.nixlore.dev>
References: <142277@nixpkgs.nixlore.dev> <142277.patch.49189584e78a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142277#discussion_r735123309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/plugin-feediron/default.nix b/pkgs/servers/tt-rss/plugin-feediron/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      It allows you to replace an article's contents by the contents of an element on the linked URL's page
> +
> +      i.e. create a "full feed".
> +    '';
> +    license = licenses.mit;
> +    homepage = "https://github.com/feediron/ttrss_plugin-feediron";
> +    maintainers = with maintainers; [ milogert ];
> +    platforms = platforms.all;

```suggestion
    inherit (tt-rss.meta) platforms;
    ;
```
