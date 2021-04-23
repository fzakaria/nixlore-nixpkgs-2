From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test/prometheus-exporters/bird: fix race condition
Date: Fri, 23 Apr 2021 20:45:25 +0000
Message-ID: <119498.c825915957@nixpkgs.nixlore.dev>
In-Reply-To: <119498@nixpkgs.nixlore.dev>
References: <119498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119498#issuecomment-825915957
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-build -A nixosTests.prometheus-exporters.bird  1.95s user 0.58s system 11% cpu 21.827 total
