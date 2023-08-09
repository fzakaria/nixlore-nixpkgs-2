From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.crytic-compile: 0.3.3 -> 0.3.4
Date: Wed, 09 Aug 2023 08:01:52 +0000
Message-ID: <247944.c1670857997@nixpkgs.nixlore.dev>
In-Reply-To: <247944@nixpkgs.nixlore.dev>
References: <247944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247944#issuecomment-1670857997
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that the old tag was removed and replaced with an identical tag, but associated with a different commit ID. This would imply that a "git push force" occurred at some point, which is generally regarded as an bad practice. From a security standpoint, it's particularly concerning.

The question arises: why would someone replace a tag with itself, albeit with a different commit ID? What purpose does this serve, especially considering that under normal circumstances, the hash should remain consistent?

If this occurs again, it might be wise to reach out to the author directly. Asking some details about the reasoning behind replacing a tag instead of simply creating a new tag or release.
