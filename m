From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alertmanager-irc-relay: init at 0.3.0
Date: Sat, 27 Mar 2021 22:10:54 +0000
Message-ID: <117759.rc602798334@nixpkgs.nixlore.dev>
In-Reply-To: <117759.patch.1559745402cc@nixpkgs.nixlore.dev>
References: <117759@nixpkgs.nixlore.dev> <117759.patch.1559745402cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117759#discussion_r602798334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/alertmanager-irc-relay/default.nix b/pkgs/servers/monitoring/alertmanager-irc-relay/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      Alertmanager IRC Relay is a bot relaying Prometheus alerts to IRC.
> +      Alerts are received from Prometheus using Webhooks and are relayed to an
> +      IRC channel
> +    '';
> +    homepage = "https://github.com/google/alertmanager-irc-relay";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ymatsiuk ];
> +    platforms = platforms.unix;

```suggestion
```

set by buildGoModule to this exact value.
