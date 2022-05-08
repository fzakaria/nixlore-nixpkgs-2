From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-base: fix eval
Date: Sun, 08 May 2022 08:46:31 +0000
Message-ID: <172040.r965411758@nixpkgs.nixlore.dev>
In-Reply-To: <172040@nixpkgs.nixlore.dev>
References: <172040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172040#pullrequestreview-965411758
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So because this is an installation CD, it isn't supposed to have state, so it's OK to have the state track the 'current' release version?

That makes sense to me.

I guess this would be more questionable when we promote using the installation cd as a 'livecd' keeping state on the harddisk, but we don't support that at all, do we?

Reviewed-by: raboof <raboof@users.noreply.github.com>
