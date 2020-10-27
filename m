From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Darwin] ruby error on ripgrep install
Date: Tue, 27 Oct 2020 22:16:15 +0000
Message-ID: <101877.c717572738@nixpkgs.nixlore.dev>
In-Reply-To: <101877@nixpkgs.nixlore.dev>
References: <101877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101877#issuecomment-717572738
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've picked this title as I don't understand why ripgrep depends on ruby

According to `nix-store -q -tree`, ruby is required by asciidoctor.
