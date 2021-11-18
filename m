From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: update patches
Date: Thu, 18 Nov 2021 14:30:51 +0000
Message-ID: <146463.c972918484@nixpkgs.nixlore.dev>
In-Reply-To: <146463@nixpkgs.nixlore.dev>
References: <146463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146463#issuecomment-972918484
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely not directly to master, as it rebuilds completely everything.  `staging-next` is conceivable at this moment (and gets to 21.11 automatically), but I think that's worth it only if the fix is very urgent... and I don't see that indicated.  Otherwise I'd expect `staging` and then a bit later backport to 21.11.
