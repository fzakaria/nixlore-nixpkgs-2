From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailsend-go: init at 1.0.10
Date: Fri, 19 Jan 2024 23:59:43 +0000
Message-ID: <252383.rc1460028023@nixpkgs.nixlore.dev>
In-Reply-To: <252383.patch.6d9ab33e8437@nixpkgs.nixlore.dev>
References: <252383@nixpkgs.nixlore.dev> <252383.patch.6d9ab33e8437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252383#discussion_r1460028023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailsend-go/default.nix b/pkgs/tools/networking/mailsend-go/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater {
> +    inherit url rev-prefix;
> +  };
> +
> +  meta = with lib; {
> +    description = "Multi-platform command line tool to send mail via SMTP protocol";
> +    homepage = url;

```suggestion
    homepage = "https://github.com/muquit/mailsend-go";
```
when we write the URl literal, anyone reviewing or checking out the package can easily visit it.
