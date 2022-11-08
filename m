From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: filestash - web-based file manager
Date: Tue, 08 Nov 2022 21:53:01 +0000
Message-ID: <169231.c1307876080@nixpkgs.nixlore.dev>
In-Reply-To: <169231@nixpkgs.nixlore.dev>
References: <169231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169231#issuecomment-1307876080
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my view, putting this into Nixpkgs is too much of a chore to keep up with maintenance. My flake automatically updates Filestash and performs a VM test, and blocks the channel so to speak if the upstream Filestash is broken, so the `master` of filestash-nix is always working. The VM Test is very basic and could do with some work though.

It would be really nice if this was merged so you could find this flake via search.nixos.org https://github.com/NixOS/nixos-search/pull/547
