From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Fri, 02 Oct 2020 02:07:06 +0000
Message-ID: <94011.c702488368@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-702488368
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My inability to provide details is mostly due to time (baby) and client confidentiality. There are Perl libraries with  bug reports a decade old having to do with not handling the correct approach properly.

On Thu, Oct 1, 2020, at 5:23 PM, 0x4A6F wrote:
>

>

> Sorry, the length of `hostname` is limited to 64, but that is not my point.
> This implementation introduces too strict type requirements, if dots are disallowed.
>

>

> Specifically the limitation to alphabetical characters at the start, which must be relaxed as stated in RFC 1123.
> RFC 1123 updates RFC 952 and was published as *Internet Standard* exactly 31 <https://datatracker.ietf.org/doc/rfc1123/history/> years ago.
> Limiting the start of `hostname` to alphabetic character is stated in `man 5 hosts`, but it is utterly outdated and not a reference on this topic (no meaningful changes as far as 2004-11-03, only referencing RFC 952).
>

>

> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-702405869>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAASXLABEPL76M47TZWR3JLSITXNZANCNFSM4PI4KHNA>.
>
