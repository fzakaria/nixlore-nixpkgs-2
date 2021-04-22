From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Thu, 22 Apr 2021 07:48:59 +0000
Message-ID: <120141.c824622396@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-824622396
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should remove the `nixFlakes` attribute since it's no longer needed. Originally it was added because `nixFlakes` was a separate branch, but that's no longer the case.

Maybe a case could be made for having a `nix-experimental` attribute that enables all the experimental features by default.
