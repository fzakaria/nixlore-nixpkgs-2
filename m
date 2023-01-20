From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: mark some broken packages as not broken
Date: Fri, 20 Jan 2023 01:12:50 +0000
Message-ID: <211517.c1397808653@nixpkgs.nixlore.dev>
In-Reply-To: <211517@nixpkgs.nixlore.dev>
References: <211517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211517#issuecomment-1397808653
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the right approach. PRs like that are very welcome. Hydra does not create the file from scratch. It doesn’t build packages marked as broken at all. So it wouldn’t know which packages to remove. We only add packages to this list semi-manually when packages break and remove them in PRs like this, when someone notices that they work.
