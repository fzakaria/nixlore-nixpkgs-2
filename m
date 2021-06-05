From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Run commands with pipefail set
Date: Sat, 05 Jun 2021 21:29:50 +0000
Message-ID: <125683.c855298255@nixpkgs.nixlore.dev>
In-Reply-To: <125683@nixpkgs.nixlore.dev>
References: <125683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125683#issuecomment-855298255
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change it self lgtm, but I'm concerned that this may break tests in surprising ways for other who do not know about this change.
Was solving `grep -q` sufficient? How many tests can we expect to be broken still?
