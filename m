From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnomeExtensions: add patch framework and fix extensions
Date: Wed, 08 Sep 2021 22:19:48 +0000
Message-ID: <137131.c915612440@nixpkgs.nixlore.dev>
In-Reply-To: <137131@nixpkgs.nixlore.dev>
References: <137131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137131#issuecomment-915612440
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me. It should work fine with patch files too and I would say the [usual advice](https://discourse.nixos.org/t/when-to-use-substituteinplace-functions-vs-a-patch/11073) on choosing files vs. `sed`ing applies. (Though here the benefit of using git to rebase patches is diminished by the built extensions possibly having different directory structure.)
