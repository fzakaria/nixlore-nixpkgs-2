From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.posix-time2: init at 2.0.0
Date: Mon, 06 Jun 2022 19:01:27 +0000
Message-ID: <176575.r997048140@nixpkgs.nixlore.dev>
In-Reply-To: <176575@nixpkgs.nixlore.dev>
References: <176575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176575#pullrequestreview-997048140
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unix-errno` won’t build with OCaml < 4.03. Please set `minimalOCamlVersion` as appropriate.
