From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix various configuration-common.nix eval errors
Date: Thu, 25 Feb 2021 23:39:25 +0000
Message-ID: <114422.c786305649@nixpkgs.nixlore.dev>
In-Reply-To: <114422@nixpkgs.nixlore.dev>
References: <114422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114422#issuecomment-786305649
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg failure is due to the evaluation error on `haskell-updates` right now (occurs during out path comparison) and thus to be expected.
