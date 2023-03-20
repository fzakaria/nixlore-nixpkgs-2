From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus.alertmanagerIrcRelay: init
Date: Mon, 20 Mar 2023 14:56:49 +0000
Message-ID: <171276.rc1142250345@nixpkgs.nixlore.dev>
In-Reply-To: <171276.patch.0810a6e018ee@nixpkgs.nixlore.dev>
References: <171276@nixpkgs.nixlore.dev> <171276.patch.0810a6e018ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171276#discussion_r1142250345
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
> @@ -0,0 +1,107 @@
> [...]
> +        Configuration for Alertmanager IRC Relay as a Nix attribute set.
> +        For a reference, check out the
> +        [example configuration](https://github.com/google/alertmanager-irc-relay#configuring-and-running-the-bot)
> +        and the
> +        [source code](https://github.com/google/alertmanager-irc-relay/blob/master/config.go).
> +
> +        Note: The webhook's URL MUST point to the IRC channel where the message
> +        should be posted. For `#mychannels` from the example, this would be

```suggestion
        should be posted. For `#mychannel` from the example, this would be
```
