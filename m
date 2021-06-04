From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Run commands with pipefail set
Date: Fri, 04 Jun 2021 16:49:17 +0000
Message-ID: <125683.c854869997@nixpkgs.nixlore.dev>
In-Reply-To: <125683@nixpkgs.nixlore.dev>
References: <125683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125683#issuecomment-854869997
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makes sense. can you please schedule a selection of tests that do some heavy piping between processes to see if we don't break anything? if a test breaks after such change then the test itself might be broken but we should handle that.
