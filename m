From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polypane: init at 10.0.1
Date: Mon, 07 Feb 2022 13:12:30 +0000
Message-ID: <158159.rc800640761@nixpkgs.nixlore.dev>
In-Reply-To: <158159.patch.832175049e3e@nixpkgs.nixlore.dev>
References: <158159@nixpkgs.nixlore.dev> <158159.patch.832175049e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158159#discussion_r800640761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/polypane/default.nix b/pkgs/applications/networking/browsers/polypane/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    longDescription = ''
> +    The stand-alone browser for ambitious developers that want to build responsive, accessible and performant websites in a fraction of the time it takes with other browsers.
> +    '';
> +    homepage = "https://polypane.app/";
> +    maintainers = with maintainers; [ zoedsoupe ];
> +    platforms = [ "x86_64-linux" ];
> +    changelog = "https://polypane.app/docs/changelog/";
> +    license = with licenses.unfree;

```suggestion
    license = licenses.unfree;
```´
this should fix the syntax errror.
