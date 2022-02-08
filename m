From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix evaluation of package sets
Date: Tue, 08 Feb 2022 17:24:47 +0000
Message-ID: <158623.c1032870061@nixpkgs.nixlore.dev>
In-Reply-To: <158623@nixpkgs.nixlore.dev>
References: <158623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158623#issuecomment-1032870061
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, actually I'd prefer not to make that change, actually. It would basically eliminate the nice error message users will get when trying to use this attribute from haskellPackages. I'll propose an alternative solution.
