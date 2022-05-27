From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnote: new package
Date: Fri, 27 May 2022 05:04:00 +0000
Message-ID: <174827.rc883271839@nixpkgs.nixlore.dev>
In-Reply-To: <174827.patch.d9cc2c8e73b2@nixpkgs.nixlore.dev>
References: <174827@nixpkgs.nixlore.dev> <174827.patch.d9cc2c8e73b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174827#discussion_r883271839
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnote/default.nix b/pkgs/applications/office/gnote/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      yelp-tools
> +    ];
> +
> +  meta = with lib; {
> +    homepage = "https://wiki.gnome.org/Apps/Gnote";
> +    description = "A note taking application";
> +    maintainers = [ maintainers.notthemessiah ];
> +    license = licenses.gpl3;

See https://gitlab.gnome.org/GNOME/gnote/-/blob/42.0/data/org.gnome.Gnote.appdata.xml.in

```suggestion
    license = licenses.gpl3Only;
```
