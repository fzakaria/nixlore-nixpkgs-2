From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Wed, 02 Dec 2020 11:43:49 +0000
Message-ID: <101142.c737178830@nixpkgs.nixlore.dev>
In-Reply-To: <101142@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#issuecomment-737178830
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comment. I added a proposal for shellcheck in the issue mentioned.
Keeping autoPatchelfHook in bash sounds reasonable considering the risk of circular dependencies.

The time might come where I'd like to optimize this further. But for now the most important issues are fixed I think.
Is there anything left to be done here?

Not sure if this helps, but this version of auto-patchelf.sh is used in mach-nix for some time now and I didn't receive any issues so far concerning .so dependencies.
