From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests/prosody: fix test
Date: Wed, 23 Nov 2022 11:11:47 +0000
Message-ID: <202491.c1324891162@nixpkgs.nixlore.dev>
In-Reply-To: <202491@nixpkgs.nixlore.dev>
References: <202491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202491#issuecomment-1324891162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: slixmpp did not do any certificate validation up until a recent security update that may well have broken the test.

#201252
