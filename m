From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically updating lxqt fails
Date: Wed, 16 Dec 2020 09:09:52 +0000
Message-ID: <106935.c745960408@nixpkgs.nixlore.dev>
In-Reply-To: <106935@nixpkgs.nixlore.dev>
References: <106935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106935#issuecomment-745960408
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I though I have removed support for lists, since they are incompatible with passing attribute path to the update scripts through `UPDATE_NIX_ATTR_PATH`. Must have gotten lost during rebase.

https://github.com/NixOS/nixpkgs/pull/107014 should fix that.
