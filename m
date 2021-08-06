From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mattermost: split and build webapp from source
Date: Fri, 06 Aug 2021 08:44:17 +0000
Message-ID: <126629.rc684063580@nixpkgs.nixlore.dev>
In-Reply-To: <126629.patch.364effada32e@nixpkgs.nixlore.dev>
References: <126629@nixpkgs.nixlore.dev> <126629.patch.364effada32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126629#discussion_r684063580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/server/default.nix b/pkgs/servers/mattermost/server/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    description = "Open-source, self-hosted Slack-alternative";
> +    homepage = "https://www.mattermost.org";
> +    license = with licenses; [ agpl3 asl20 ];
> +    maintainers = with maintainers; [ fpletz ryantm ];
> +    platforms = platforms.unix;
> +  };
> +
> +}

```suggestion
  };
}
```
