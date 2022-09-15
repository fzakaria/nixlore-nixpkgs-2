From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mynewt-newtmgr: init at 1.10.0
Date: Thu, 15 Sep 2022 03:56:43 +0000
Message-ID: <191233.rc971498972@nixpkgs.nixlore.dev>
In-Reply-To: <191233.patch.4b3f728f6d6c@nixpkgs.nixlore.dev>
References: <191233@nixpkgs.nixlore.dev> <191233.patch.4b3f728f6d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191233#discussion_r971498972
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mynewt-newtmgr/default.nix b/pkgs/tools/misc/mynewt-newtmgr/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    description = "Tool to communicate with devices running Mynewt OS";
> +    longDescription = ''
> +    Newt Manager (newtmgr) is the application tool that enables a user to
> +    communicate with and manage remote devices running the Mynewt OS
> +    '';
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ bezmuth ];
> +    platforms = platforms.unix;

```suggestion
```
`buildGoModule` sets `platforms` by default.
