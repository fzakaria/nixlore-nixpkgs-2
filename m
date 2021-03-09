From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nmap licensing has changed
Date: Tue, 09 Mar 2021 07:02:38 +0000
Message-ID: <105119.c793468533@nixpkgs.nixlore.dev>
In-Reply-To: <105119@nixpkgs.nixlore.dev>
References: <105119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105119#issuecomment-793468533
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, now there's an update here that we may want to act on: https://github.com/nmap/nmap/issues/2199#issuecomment-792048244

To quote the post:
> OK. Effective immediately, Nmap 7.91 (which is the current version) and 7.90 can also be used and redistributed under the previous (Nmap 7.80) license terms. We've also added this license grant statement to the NPSL summary page and posted the old license terms on Nmap.org along with a note that they can apply to 7.90 and 7.91 as well. Meanwhile, everyone who prefers the NPSL can continue using that.
>
> We are still hoping to do a major license review before the next Nmap release, and we will consider all the great feedback posted here. But that release is probably months away, so we hope this new license grant helps in the meantime.

This means that `nmap` 7.91 is now available under the same license as 7.80 is. The license that 7.80 uses is still a "bad license" because it's still a custom license. But it's a license that we and other distributions have considered good because it was assumed to be GPLv2.

So I'm thinking that we could upgrade `nmap` to 7.91 by now, because it's still not good, but it's not worse than before except we are aware of it now.

Then we just hope that they do some good re-licensing in a future release.
