From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] buildGoModule: allow modSha256
Date: Wed, 22 Jul 2020 06:20:22 +0000
Message-ID: <93624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93624
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really happy about proposing this but I think we need some way of reliably dealing with these cases when `go mod vendor` doesn't work that doesn't require manual intervention.

Allowing the use of the previous implementation as a last resort seems the easiest approach.

cc @kalbasit @marsam @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93624
base-commit: c88d0fd7a8a1c99a91daeecbc88ea2ce024dfa83
