From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Fri, 04 Jun 2021 09:50:54 +0000
Message-ID: <125234.c854542240@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-854542240
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"netbsdelf" on i*86 only feels more correct to me, but it does come at the expense of having a special case.  I think I have a mild preference for it over hardcoding "netbsdelf".

What do you imagine being fixed upstream?  autoconf already recognises "i686-unknown-netbsd", but it assumes it's a.out, and then says it doesn't support it.  AIUI, a.out hasn't been the right choice since the 90s, so it must be a backwards compatibility thing?  Since it already recognizes it, I'd expect it to be fairly difficult to change that behaviour?
