From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 21:41:31 +0000
Message-ID: <179136.c2187458148@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187458148
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the change to `use e.g. nix-prefetch-git` is also bad, because it introduces yet another dependency, and does not link an instruction to get it. What was wrong with trying to build and getting the hash from the log?

The Nixpkgs manual has a brief section explaining that you're slightly more susceptible to MITM attacks if you fetch twice, and until recently it recommended using a prefetch tool, but in [the current version](https://nixos.org/manual/nixpkgs/stable/#chap-pkgs-fetchers-caveats) it looks like passing `""` is now the recommended method. Which is probably what most people were already doing.

---

re: improving the experience for new Nix users, I like the direction https://github.com/nix-community/nix-init and https://github.com/nix-community/dream2nix are going in.
