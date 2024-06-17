From: "GabTheBab" <GabTheBab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windscribe
Date: Mon, 17 Jun 2024 11:26:10 +0000
Message-ID: <158368.c2173133236@nixpkgs.nixlore.dev>
In-Reply-To: <158368@nixpkgs.nixlore.dev>
References: <158368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158368#issuecomment-2173133236
X-GitHub-Login: GabTheBab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing something like this works. 
```
    environment.etc = {
      "windscribe/cert.pem" = {
        source = "${cfg.package}/etc/windscribe/cert.pem";
      };

      "windscribe/cgroups-down" = {
        source = "${cfg.package}/etc/windscribe/cgroups-down";
      };

      "windscribe/cgroups-up" = {
        source = "${cfg.package}/etc/windscribe/cgroups-up";
      };

      "windscribe/dns-leak-protect" = {
        source = "${cfg.package}/etc/windscribe/dns-leak-protect";
      };

      "windscribe/install-update" = {
        source = "${cfg.package}/etc/windscribe/install-update";
      };

      "windscribe/update-network-manager" = {
        source = "${cfg.package}/etc/windscribe/update-network-manager";
      };

      "windscribe/update-resolv-conf" = {
        source = "${cfg.package}/etc/windscribe/update-resolv-conf";
      };

      "windscribe/update-systemd-resolved" = {
        source = "${cfg.package}/etc/windscribe/update-systemd-resolved";
      };
    };
