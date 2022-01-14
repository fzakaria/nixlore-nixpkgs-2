From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Use `fetchFromGitHub` instead of `fetchurl`.
Date: Fri, 14 Jan 2022 14:55:55 +0000
Message-ID: <155012.r853009516@nixpkgs.nixlore.dev>
In-Reply-To: <155012@nixpkgs.nixlore.dev>
References: <155012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155012#pullrequestreview-853009516
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Could you explain what is the purpose of this change. (And also in the commit message.)
- The commit message should be prefixed by `maintainers/team-list: ` and `php: ` tags, respectively.
- I believe we already discussed switching from published tarballs to `fetchFromGitHub` in the past but I cannot find any other reference than https://github.com/NixOS/nixpkgs/pull/73151#discussion_r347748862.
- This will also break users of `generic.nix` like [nix-phps](https://github.com/fossar/nix-phps) but we probably should not consider this a public API.
