From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Tue, 27 Jun 2023 17:15:48 +0000
Message-ID: <236278.c1609926760@nixpkgs.nixlore.dev>
In-Reply-To: <236278@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#issuecomment-1609926760
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, this is a strange Ruby library (like angr for Python or BAP in OCaml) - very tied to its environment because of lots of moving parts.

Yes - a hassle to update, but I'm not sure there's a better solution (especially given the Ruby ecosystem + Nix's tooling around it, as I have learned while reviewing this PR)
