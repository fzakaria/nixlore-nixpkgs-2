From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Mon, 10 May 2021 05:07:33 +0000
Message-ID: <121555.c836179633@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-836179633
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not against a flag for including only prod dependencies, but I don't think it is a priority. mix2nix creates a package definition for dev dependencies, but if you do not need them, you can simply not list them in your default.nix file.

I intentionally did not want mix2nix to try to write the user's default.nix file, which is a big difference between it and some of the similar projects.
