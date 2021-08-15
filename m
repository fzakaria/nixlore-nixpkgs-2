From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package removal request
Date: Sun, 15 Aug 2021 11:40:03 +0000
Message-ID: <132610.c899037452@nixpkgs.nixlore.dev>
In-Reply-To: <132610@nixpkgs.nixlore.dev>
References: <132610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132610#issuecomment-899037452
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm somewhat hesitant to dig up this thread again, I think it would probably be best to post this publicly after all, because it's starting to feel like disputes like this are becoming a recurring issue, and I don't think we're dealing with it very well as a community right now.

@notgne2 While *in principle* I agree with your technical criticism of a hash check being ineffective for cheating protection, your hostility was IMO uncalled for. It would have been enough to stick with the technical point on how it can't work, without trying to squeeze words like "broken" and "misinformed" into every other sentence, or generally talking to/about @peppy with such a patronizing tone.

Comments and phrasing like these, for example:

> and if you really think that this patch/bypass is some kind of divine secret bestowed upon my by the gods

> prioritizing the NixOS users and community over the odd descision making of some developers.

> if you do not want me distributing fixed copies of you game, I suggest you change your license.

> If your wishes are to make it more difficult for NixOS users to play osu! because of a developmental mistake

... are really not acceptable; they don't contribute any actionable information to the discussion, they don't establish a common understanding that we can move forward from, their only purpose (at least in that phrasing) seems to be to direct anger at @peppy.

I do not think that this is something we should be doing - *or accepting* - as a community, especially considering that Nix *does* still use a relatively uncommon packaging model and some degree of misunderstanding by others should therefore be expected, however frustrating it may be. It's at least partly on us to compensate for that, eg. by patiently clarifying the reason for certain decisions.

Additionally, these sorts of discussions should really be approached from an assumption of good faith; prioritizing *understanding somebody's concern*, without being judgmental, without drawing any conclusions until the exact concern is clear. In this case, that concern seems to be "it breaks stuff because it is effectively misreporting the version", which is a legitimate and solvable concern.

We could have gotten there without the personal attacks, and in that case we might have come to a solution other than removal.
