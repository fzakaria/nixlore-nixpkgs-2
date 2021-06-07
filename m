From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sourcehut secrets
Date: Mon, 07 Jun 2021 16:16:59 +0000
Message-ID: <126090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126090
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an option to read keys from a file so that they don't end up in the nix store? Something similar to what wireguard has:
`networking.wireguard.interfaces.<name>.privateKeyFile` instead of `networking.wireguard.interfaces.<name>.privateKey`?

_Originally posted by @pinpox in https://github.com/NixOS/nixpkgs/issues/113244#issuecomment-855977208_

What's the best way to do this? TOML nor sourcehut allow a "from file" ability. So next best option is to have a `config.ini.template` in `/etc/sr.ht` and a service that fills in the details imperatively into the actual `config.ini` from non-nix-store'd files prior to services starting?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126090
