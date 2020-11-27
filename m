From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: what's the correct info string for a shell session?
Date: Fri, 27 Nov 2020 23:49:29 +0000
Message-ID: <105186.c735012960@nixpkgs.nixlore.dev>
In-Reply-To: <105186@nixpkgs.nixlore.dev>
References: <105186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105186#issuecomment-735012960
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are not standardized as fair as I can tell. ShellSession is what
GitHub (but not GitLab) supports but it does not really support marking
prompts non-selectable. We would need to make prompts unselectable in
our toolchain either way and it does not really matter what we choose,
as long as we settle on something.

On Fri, Nov 27, 2020 at 15:40, Ryan Mulligan <notifications@github.com>
wrote:
> @jtojnar requested using ShellSession in #105007 (comment)
>
> I see various references to using console for sh-session files.
>
> Is there some canonical documentation we can find to favor one over
> the other?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
