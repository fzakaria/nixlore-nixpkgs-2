From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] texlive: add new tlpdb parser [WIP]
Date: Wed, 09 Jun 2021 03:26:29 +0000
Message-ID: <121511.c857342803@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511#issuecomment-857342803
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xworld21 I don't have too much time to review this right now. This is a big change, and I'm not clear on why we are worse off without this. Also, it makes me wonder if interpreting json from nix causes any regression in cpu/memory needed to evaluate the `texlive` packages. Another concern that I have is that this is written elegantly but still in Perl, and it might be harder for people in the community to maintain/review this if they don't know Perl.
