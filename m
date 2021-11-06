From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: add new configuration options
Date: Sat, 06 Nov 2021 20:39:31 +0000
Message-ID: <142654.r799474661@nixpkgs.nixlore.dev>
In-Reply-To: <142654@nixpkgs.nixlore.dev>
References: <142654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142654#pullrequestreview-799474661
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks great!

I can confirm the manual, including the option documentation, builds using:
`nix-build nixos/release.nix -A manualHTML.x86_64-linux`
and looks OK. 

It would be nice of course to clean up those points you mentioned but it's certainly not a blocker for this PR.

Reviewed-by: basvandijk <basvandijk@users.noreply.github.com>
