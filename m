From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-chromecast: init at 0.2.5
Date: Sun, 08 Nov 2020 13:48:37 +0000
Message-ID: <103126.rc519404400@nixpkgs.nixlore.dev>
In-Reply-To: <103126.patch.cea51f0cb92b@nixpkgs.nixlore.dev>
References: <103126@nixpkgs.nixlore.dev> <103126.patch.cea51f0cb92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103126#discussion_r519404400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/go-chromecast/default.nix b/pkgs/applications/video/go-chromecast/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version} -X main.commit=${src.rev} -X main.date=unknown" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/vishen/go-chromecast";
> +    description = "CLI for Google Chromecast, Home devices and Cast Groups";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.marsam ];

```suggestion
    maintainers = with maintainers; [ marsam ];
```
