From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/zigbee2mqtt: apply rfc42 and harden systemd unit
Date: Fri, 30 Apr 2021 00:09:57 +0000
Message-ID: <120529.c829709078@nixpkgs.nixlore.dev>
In-Reply-To: <120529@nixpkgs.nixlore.dev>
References: <120529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120529#issuecomment-829709078
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sweber83 Updated. Please, please retest. I want to get this into 21.05. I've also converted the module to RFC 0042, so `config` has been renamed to `settings` and the config generation has been updated, the attrset in there can stay as is. Release notes have been added accordingly.

I've also restored the test case and relaxed the DevicePolicy.

@GrahamcOfBorg test zigbee2mqtt.
