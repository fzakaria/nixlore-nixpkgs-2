From: "dongcarl" <dongcarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nginx: Allow empty port for listen directive (for unix socket)
Date: Mon, 25 Sep 2023 13:40:29 +0000
Message-ID: <257262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257262
X-GitHub-Login: dongcarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When listening on unix sockets, it doesn't make sense to specify a port for nginx's listen directive.

Since nginx defaults to port 80 when the port isn't specified (but the address is), we can change the default for the option to null as well without changing any behaviour.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257262
base-commit: 354d127959044be2ee5bcaf6ed86969a301322aa
