From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/zigbee2mqtt: apply rfc42 and harden systemd unit
Date: Fri, 30 Apr 2021 18:03:06 +0000
Message-ID: <120529.c830267132@nixpkgs.nixlore.dev>
In-Reply-To: <120529@nixpkgs.nixlore.dev>
References: <120529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120529#issuecomment-830267132
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on an assertion, that pokes users to migrate to settings still, then this should be good to merge.

> trace: warning: The option `services.zigbee2mqtt.config' defined in `<unknown-file>' has been renamed to `services.zigbee2mqtt.settings'.

Things continue to work, but people get bugged to migrate. :partying_face:
