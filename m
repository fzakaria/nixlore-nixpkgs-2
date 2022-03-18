From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttchat: init at 0.1.6
Date: Fri, 18 Mar 2022 18:36:02 +0000
Message-ID: <161861.rc830259475@nixpkgs.nixlore.dev>
In-Reply-To: <161861.patch.5b25c2c2f8ed@nixpkgs.nixlore.dev>
References: <161861@nixpkgs.nixlore.dev> <161861.patch.5b25c2c2f8ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161861#discussion_r830259475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttchat/default.nix b/pkgs/tools/misc/ttchat/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    description = "Connect to a Twitch channel's chat from your terminal";
> +    homepage = "https://github.com/atye/ttchat";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ wolfangaukang ];
> +  };
> +
> +}

```suggestion
  };
}
```
