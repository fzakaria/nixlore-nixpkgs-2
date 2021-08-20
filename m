From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Fri, 20 Aug 2021 12:59:13 +0000
Message-ID: <100419.c902674886@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-902674886
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a lot of experience with `nixos-shell`, but I'd expect it to not work well with setuid/setgid wrappers. Have you tried with a regular eg. `nixos-rebuild test -I nixpkgs=<local-nixpkgs>`?
