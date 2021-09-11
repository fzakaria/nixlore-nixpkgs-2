From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird-78: Update to fix CVE-2021-38495
Date: Sat, 11 Sep 2021 05:39:23 +0000
Message-ID: <137226.c917345769@nixpkgs.nixlore.dev>
In-Reply-To: <137226@nixpkgs.nixlore.dev>
References: <137226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137226#issuecomment-917345769
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2, to update `thunderbird-bin`, run `nix-shell maintainers/scripts/update.nix --argstr package pkgs.firefox-bin-unwrapped`.

Could you drop the commit for `thunderbird-91`? It conflicts with `master`.
