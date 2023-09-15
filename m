From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: Drop default Perl package
Date: Fri, 15 Sep 2023 16:16:53 +0000
Message-ID: <254942.c1721534204@nixpkgs.nixlore.dev>
In-Reply-To: <254942@nixpkgs.nixlore.dev>
References: <254942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254942#issuecomment-1721534204
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nixos-generate-config` is a bit difficult imo… This would mean that existing systems would lose their installed nanos. We could bind that to the state version but I'd rather have this feature fully removed instead rahter than disabling it conditionally.
Does anyone disagree with dropping the entire functionality, adding nano to the `nixos-generate-config`, and putting the now removed packages as the first bullet point in the changelog under breaking changes?
