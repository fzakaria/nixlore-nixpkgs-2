From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix build blocked by deadlocked python tests
Date: Mon, 20 Feb 2023 09:40:02 +0000
Message-ID: <217247.c1436635434@nixpkgs.nixlore.dev>
In-Reply-To: <217247@nixpkgs.nixlore.dev>
References: <217247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217247#issuecomment-1436635434
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can already cancel a build after log lines stop appearing, with [max-silent-time](https://nixos.org/manual/nix/stable/command-ref/conf-file.html?highlight=log%20timeout#conf-max-silent-time).

I don't think detecting the deadlock itself is feasible without significant overhead.
