From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ran: init at 0.1.6
Date: Thu, 02 Sep 2021 11:53:55 +0000
Message-ID: <136439.rc701010201@nixpkgs.nixlore.dev>
In-Reply-To: <136439.patch.fe67ac307f6e@nixpkgs.nixlore.dev>
References: <136439@nixpkgs.nixlore.dev> <136439.patch.fe67ac307f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136439#discussion_r701010201
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/ran/default.nix b/pkgs/servers/http/ran/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/m3ng9i/ran";
> +    description = "Ran is a simple web server for serving static files";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ tomberek ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
