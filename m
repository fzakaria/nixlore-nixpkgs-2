From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: init at 1.99.5
Date: Sat, 23 Jan 2021 12:32:29 +0000
Message-ID: <110564.rc563147569@nixpkgs.nixlore.dev>
In-Reply-To: <110564.patch.bdb60d7fa94b@nixpkgs.nixlore.dev>
References: <110564@nixpkgs.nixlore.dev> <110564.patch.bdb60d7fa94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110564#discussion_r563147569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pyspread/default.nix b/pkgs/applications/office/pyspread/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      pyspread expects Python expressions in its grid cells, which makes a
> +      spreadsheet specific language obsolete. Each cell returns a Python object
> +      that can be accessed from other cells. These objects can represent
> +      anything including lists or matrices.
> +    '';
> +    license = with licenses; gpl3Plus;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = with platforms; all;

```suggestion
    platforms = platforms.all;
```
