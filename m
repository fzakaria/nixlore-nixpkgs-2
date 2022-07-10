From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt `mkDerivation` is slightly broken, redundant and should be deprecated
Date: Sun, 10 Jul 2022 15:04:52 +0000
Message-ID: <180841.c1179745170@nixpkgs.nixlore.dev>
In-Reply-To: <180841@nixpkgs.nixlore.dev>
References: <180841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180841#issuecomment-1179745170
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is on its way out, so we should probably then just clean up the remaining expressions.

Is it possible to just change every occurrence of `mkDerivation` to `stdenv.mkDerivation`, then?
