From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security: Wireguard generatePrivateKeyFile NixOS option allows unprivileged private key read
Date: Fri, 30 Apr 2021 16:25:44 +0000
Message-ID: <121288.c830210458@nixpkgs.nixlore.dev>
In-Reply-To: <121288@nixpkgs.nixlore.dev>
References: <121288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121288#issuecomment-830210458
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are similar problems in

- [ ] `nixos/modules/services/amqp/rabbitmq.nix` (@binarin @edef1c @roberth)
- [ ] `nixos/modules/services/monitoring/zabbix-proxy.nix` and `nixos/modules/services/monitoring/zabbix-server.nix` (@aanderse)
- [ ] `nixos/modules/services/continuous-integration/buildkite-agents.nix` (@Mic92 @yorickvP)
- [ ] `nixos/modules/services/scheduling/atd.nix` (@peterhoeg @bjornfor)
- [ ] `nixos/modules/services/games/terraria.nix` (@evanjs @dasJ)
- [ ] `nixos/modules/services/misc/redmine.nix` (@aanderse @zimbatm)
- [ ] `nixos/modules/services/misc/gogs.nix` (@braunse @Ekleog)
- [ ] `nixos/modules/services/misc/gitea.nix` (@clerie @Ma27 @Izorkin @srhb)
- [ ] ...

`nixos/modules/services/security/privacyidea.nix` does it correctly :tada:
