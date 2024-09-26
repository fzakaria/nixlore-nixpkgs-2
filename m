From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: use shellcheck only where supported
Date: Thu, 26 Sep 2024 22:10:59 +0000
Message-ID: <240348.c2378024906@nixpkgs.nixlore.dev>
In-Reply-To: <240348@nixpkgs.nixlore.dev>
References: <240348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240348#issuecomment-2378024906
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#339272 will break this. Probably no other option than using `tryEval` then.
