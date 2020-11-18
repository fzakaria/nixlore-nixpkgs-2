From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: init at 0.6.6
Date: Wed, 18 Nov 2020 03:33:34 +0000
Message-ID: <102497.rc525737593@nixpkgs.nixlore.dev>
In-Reply-To: <102497.patch.9df15228fcdc@nixpkgs.nixlore.dev>
References: <102497@nixpkgs.nixlore.dev> <102497.patch.9df15228fcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102497#discussion_r525737593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Streaming music player that finds free music for you";
> +    homepage = "https://nuclear.js.org/";
> +    license = licenses.agpl3Plus;
> +    maintainers = [ maintainers.ivar ];

```suggestion
    maintainers = with maintainers; [ ivar ];
```
