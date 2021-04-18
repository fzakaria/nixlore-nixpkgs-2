From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: 4.0.5 -> 4.0.8
Date: Sun, 18 Apr 2021 17:30:30 +0000
Message-ID: <119765.rc615429513@nixpkgs.nixlore.dev>
In-Reply-To: <119765.patch.389ed7fd8f92@nixpkgs.nixlore.dev>
References: <119765@nixpkgs.nixlore.dev> <119765.patch.389ed7fd8f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119765#discussion_r615429513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/appdaemon.nix b/pkgs/servers/home-assistant/appdaemon.nix
> @@ -3,79 +3,63 @@
> [...]
> +    voluptuous
> +    websocket_client
> +    yarl
>    ];
>  
>    # no tests implemented
> -  doCheck = false;
> +  #doCheck = false;

```suggestion
```
