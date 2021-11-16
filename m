From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: split into mattermost-server and mattermost-webapp
Date: Tue, 16 Nov 2021 12:25:55 +0000
Message-ID: <142140.rc750219133@nixpkgs.nixlore.dev>
In-Reply-To: <142140.patch.4ecb5f08baae@nixpkgs.nixlore.dev>
References: <142140@nixpkgs.nixlore.dev> <142140.patch.4ecb5f08baae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142140#discussion_r750219133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/webapp/default.nix b/pkgs/servers/mattermost/webapp/default.nix
> @@ -0,0 +1,30 @@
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
