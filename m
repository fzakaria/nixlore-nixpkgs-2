From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable tests
Date: Mon, 22 Nov 2021 16:28:42 +0000
Message-ID: <144762.c975698748@nixpkgs.nixlore.dev>
In-Reply-To: <144762@nixpkgs.nixlore.dev>
References: <144762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144762#issuecomment-975698748
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd probably suggest that this `preFixup` part (already turned off in some cases) gets also turned off at least in the `unbound-full` case, as there's probably very little benefit in avoiding the openssl dependency in there.  (and we probably can't claim that nettle is so much better than openssl that we really want to prefer it here)

What do you think?
