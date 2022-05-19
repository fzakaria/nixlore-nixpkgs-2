From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.marshmallow: 3.13.0 -> 3.15.0
Date: Thu, 19 May 2022 05:38:59 +0000
Message-ID: <173429.c1131230609@nixpkgs.nixlore.dev>
In-Reply-To: <173429@nixpkgs.nixlore.dev>
References: <173429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173429#issuecomment-1131230609
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A hash for deepdiff is not updated, so nix uses cached copy of 5.7.0, but build succeeds because of disabled test.
