From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasura: 2.0.7 -> 2.0.9
Date: Mon, 25 Oct 2021 12:20:06 +0000
Message-ID: <139621.c950868578@nixpkgs.nixlore.dev>
In-Reply-To: <139621@nixpkgs.nixlore.dev>
References: <139621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139621#issuecomment-950868578
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version is passed in via `ldflags` usually during the build, may need to adjust that for those packages where it's wrong.
