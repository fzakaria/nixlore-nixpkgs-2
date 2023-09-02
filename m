From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verifpal: 0.27.0 > 0.27.2
Date: Sat, 02 Sep 2023 07:31:47 +0000
Message-ID: <251836.r1608013529@nixpkgs.nixlore.dev>
In-Reply-To: <251836@nixpkgs.nixlore.dev>
References: <251836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251836#pullrequestreview-1608013529
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Do not `import <nixpkgs> {}` inside `nixpkgs/pkgs`. The derivation must stay inside `default.nix`.
