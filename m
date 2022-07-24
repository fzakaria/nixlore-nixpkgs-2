From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tere: init at 1.1.0
Date: Sun, 24 Jul 2022 17:27:26 +0000
Message-ID: <182654.rc928289089@nixpkgs.nixlore.dev>
In-Reply-To: <182654.patch.bf182e4decd7@nixpkgs.nixlore.dev>
References: <182654@nixpkgs.nixlore.dev> <182654.patch.bf182e4decd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182654#discussion_r928289089
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # https://github.com/mgunyho/tere/issues/44
> +  cargoPatches = [ ./brokentest.patch ];
> +
> +  meta = with lib; {
> +    description = "A faster alternative to cd + ls";
> +    homepage = "https://github.com/mgunyho/tere";
> +    license = licenses.eupl12;
> +    maintainers = [ maintainers.ProducerMatt ];

```suggestion
    maintainers = with maintainers; [ ProducerMatt ];
```
