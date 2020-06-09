From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytalk: init at 3.3.0
Date: Tue, 09 Jun 2020 17:58:35 +0000
Message-ID: <89857.rc437616688@nixpkgs.nixlore.dev>
In-Reply-To: <89857.patch.1d474cb58061@nixpkgs.nixlore.dev>
References: <89857@nixpkgs.nixlore.dev> <89857.patch.1d474cb58061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89857#discussion_r437616688
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ytalk/default.nix b/pkgs/applications/networking/instant-messengers/ytalk/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  buildInputs = [ ncurses ];
> +
> +  meta = {
> +    homepage    = http://ytalk.ourproject.org;
> +    description = "A terminal based talk client";
> +    platforms   = stdenv.lib.platforms.unix;
> +    maintainers = with stdenv.lib.maintainers; [ radvendii ];

```suggestion
    maintainers = with stdenv.lib.maintainers; [ taeer ];
```
`randvendii` is not in the maintainers list, is `taeer` the correct handle?
