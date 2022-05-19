From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rescursiveUpdateUntil` tries to merge non-set types
Date: Thu, 19 May 2022 14:01:06 +0000
Message-ID: <169044.c1131731196@nixpkgs.nixlore.dev>
In-Reply-To: <169044@nixpkgs.nixlore.dev>
References: <169044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169044#issuecomment-1131731196
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking more about this, yes I believe this is a bug that should be fixed, specifically by changing `recursiveUpdateUntil` to throw a better error message than the one it currently throws.
