From: "JuJulius-Pepperwood" <JuJulius-Pepperwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: Revert add an option to let user use offensive
Date: Wed, 16 Nov 2022 18:00:47 +0000
Message-ID: <201391.c1317433077@nixpkgs.nixlore.dev>
In-Reply-To: <201391@nixpkgs.nixlore.dev>
References: <201391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201391#issuecomment-1317433077
X-GitHub-Login: JuJulius-Pepperwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hopefully this didn't come out as disrespectful, I'm not that well-versed in English.

No, not at all, I think we are having a great discussion here, respectful, factual and analytical. That is more than I expected, given the touchiness of the subject.

> 
> First of all, good find, I was not aware that the package contains a depiction of swastika. That is indeed peculiar.
> 
> > I agree that it is an optional flag. I respectfully disagree in not enabling racism. Adding a clear path from not racism to racism is enabling it.
> 
> Well, I guess we just have a different perspectives on this matter. I am completely indifferent to these quotes and I don't take any offense in them personally, and even if I took offense, I'd consider it a private matter that I got offended by the text on the screen. I also don't think that the mere existence of racist quotes or words could enable racism. I also know for a fact that it's possible to steal something from someone, but that doesn't make me want to become a thief.
> 

You are right, it is not enabling. I take that back. Still, I think having a flag that among other things enables all the things mentioned so far, is not good. I think we agree at this point that it's not enabling, it's definitely not condoning. It's a presence whose existence can be interpreted in different ways by different people. One of the interpretations is that it makes nixpkgs not-as-welcoming as it could be, and I want it removed so that this interpretation can be squashed. This is the reason ubuntu pulled their equivalent package when it was pointed out to them.

> 
> > I would like to see this filtering done upstream
> 
> In that case I believe it would be better to discuss this with upstream. Personally, I think that we should package software with the desire to replicate and follow upstream's intentions (or at least try doing it)... or don't package it at all.

In principle, I agree on both points. In practice, I have read the blog of the upstream maintainer. He is very open about his views, goals, aspirations. I will not go into detail, here and now is not the place. Feel free to read the maintainer's blog and draw your own conclusions, I have drawn mine, they will not change and if we start discussing such things here we will lose track of what we want to do. But, I don't want to reach out to upstream.

[sidenote: I have snipped a bunch of stuff here, I want to kind of nip the discussion wrt legality. I don't have a legal background, I'm just a programmer who likes nix. I'm not using my real account/name for protection, not subterfuge. I don't want actual nazis to escalate this thread into real life harassment. If you don't like the anonymity, let me know, and I can talk to one of the moderators and they can vouch that I am not doing sockpuppeting or pretending to be someone I am not or anything else.]

> Should we also remove other packages that could be considered illegal in other countries?

This is a reasonable and expected question. My answer is that drawing equivalences and expanding the question to be generally about nixpkgs and legality kind of goes out of scope. I brought up the legality as an argument because of the intersection of laws and swastikas/hitler quotes. For the other cases, the moral/social/political context of what is banned is different, so I reject the notion of equivalence. It might also be worth pointing out that this is not just Germany, but tens of countries across the world that ban nazi symbols in public: https://en.wikipedia.org/wiki/Bans_on_Nazi_symbols.  nixpkgs is not violating any laws, i don't think, but in spirit a lot of countries agree and I am not aware of any that disagree, e.g. countries that make flying nazi flags mandatory.

The notion of precedent is important. We could stop here, merge the removal, with the record saying that this is not a general precedent. It would only be a precedent in the very narrow context of adding new flags or default source fetching of nazi symbols in the fortune package. This will not be a statement about other stuff.

> 
> My point is that these things depend entirely on the interpretation of the law. I am no expert in this and I assume you are not either (please correct me if I'm wrong). So let's not make any hasty decisions.
> 

I am not bringing forth hasty suggestions, I hope. If I may use an analogy, I feel like we are on the first step on a bridge, and it made a weird sound. Let's take a small step back and discuss from the ground whether the bridge is safe to cross.
Removing the package as a whole is a huge step back, I am not proposing that.

From what I see here in this thread, the PR that added the flag was merged without full awareness of what the flag enabled. With the benefit of hindsight, it might never have been merged. Let's undo that and give us space and time to make the decision to add the flag with a more complete context. Which brings us to:

> Let's first formalize this and ask the community. I'm willing to help and give my thoughts on this topic if you or someone else could draft an RFC.

I more than agree. This process will take time, so I very much see it as a prerequisite that we undo the flag addition now and remake the decision with a fuller context and an accepted RFC to guide us.

So with the RFC in mind, I say let's:
- remove the flag, it's contentious and added without the full knowledge of the contents of fortune
- Start the RFC process. Let us discuss what the scope of the RFC should be, legal, moral, very focused on nazi stuff? What do we want to solve?
- Once we have the community consensus and framework, let's revisit this but from the side of merging it again, not removing it.

Are you ok with this?

>Why assume that you know what the user wants more than they do? It's very condescending.

Please refrain from ascribing such intentions. I am trying not to be condescending, I am not telling the users what to do. I have multiple times mentioned that overlays exist to allow users to do what they want. I dislike your tone, please keep things civil and without attaching intents.
