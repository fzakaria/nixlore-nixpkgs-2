From: "thomask77" <thomask77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iperf3 should also open UDP port when openFirewall is set
Date: Thu, 22 Dec 2022 08:00:17 +0000
Message-ID: <207216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207216
X-GitHub-Login: thomask77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @teto @dasJ @pennae !

The iperf3 module only opens the TCP port:

https://github.com/NixOS/nixpkgs/blob/nixos-22.11/nixos/modules/services/networking/iperf3.nix#L62

I think that should be changed to also open the UDP port.

best regards,
Thomas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207216
