From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networkd: Revert "Add routes from interfaces to [Route] section of .network file"
Date: Fri, 21 Jan 2022 16:07:07 +0000
Message-ID: <156068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156068
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately NixOS/nixpkgs#144590 broke the `networking.networkd.static` test which blocks nixos-unstable. As a solution does not seem immediately obvious, revert it in the meantime.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156068
base-commit: 2be8dd990833dc07e338bc27489a211347bf94b9
