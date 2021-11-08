From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srain: init at 1.3.0
Date: Mon, 08 Nov 2021 03:01:56 +0000
Message-ID: <144992.rc744376807@nixpkgs.nixlore.dev>
In-Reply-To: <144992.patch.8ea080fa3591@nixpkgs.nixlore.dev>
References: <144992@nixpkgs.nixlore.dev> <144992.patch.8ea080fa3591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144992#discussion_r744376807
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/srain/default.nix b/pkgs/applications/networking/irc/srain/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  mesonBuildType = "release";
> +
> +  meta = with lib; {
> +    description = "Modern IRC client written in GTK.";
> +    homepage = "https://srain.im";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ "rewine" ];

```suggestion
    maintainers = with maintainers; [ rewine ];
```
