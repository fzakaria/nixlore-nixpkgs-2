From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fortune: Revert add an option to let user use offensive
Date: Wed, 16 Nov 2022 16:54:53 +0000
Message-ID: <201391.c1317344323@nixpkgs.nixlore.dev>
In-Reply-To: <201391@nixpkgs.nixlore.dev>
References: <201391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201391#issuecomment-1317344323
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JuJulius-Pepperwood 

First of all, good find, I was not aware that the package contains a depiction of swastika. That is indeed peculiar.

> I agree that it is an optional flag. I respectfully disagree in not enabling racism. Adding a clear path from not racism to racism is enabling it.

Well, I guess we just have a different perspectives on this matter. I am completely indifferent to these quotes and I don't take any offense in them personally, and even if I took offense, I'd consider it a private matter that I got offended by the text on the screen. I also don't think that the mere existence of racist quotes or words could enable racism. I also know for a fact that it's possible to steal something from someone, but that doesn't make me want to become a thief.

Hopefully this didn't come out as disrespectful, I'm not that well-versed in English.

> I would like to see this filtering done upstream

In that case I believe it would be better to discuss this with upstream. Personally, I think that we should package software with the desire to replicate and follow upstream's intentions (or at least try doing it)... or don't package it at all.

> This got me thinking. Say I am a user of nixpkgs in [Germany](https://en.wikipedia.org/wiki/Bans_on_Nazi_symbols). I like fortune, and I install the default package. One day, there is a cache miss, or I want to update fortune so I run nix-build. In this case, the derivation in nixpkgs realizes the fortune source archive in my nix store, which completely unbeknownst to me includes nazi symbolism.

> If my computer is searched for whatever reason by authorities, I am exposed to risk. The risk is that I can end up in a legally involved situation.

> Or more importantly, any NixOS server that has built and still builds the default fortune has fetched and holds an archive with nazi symbolism. Is that server in Germany, exposed to German laws? Is that server paid for by a company that doesn't want want to be exposed to such a situation? There is legal and publicity risk now.

Given this logic we should remove this package altogether because its tarball can be considered illegal.

Should we also remove other packages that could be considered illegal in other countries? For instance, in my country (Russia) it's [illegal](https://www.consultant.ru/document/cons_doc_LAW_10699/4618fd95c30a6fbe7717ceaebf64f082e735c9ad/) to negatively portray or discredit the Russian Armed Forces (RAF) and RAF's actions (especially regarding the ongoing conflict in Ukraine), you can also [get into trouble](https://www.msk.kp.ru/online/news/4882508/) by promoting or soliciting donations to Ukraine. Should we also remove a plethora of packages that include in them political statements that can somehow negatively portray RAF and/or solicit said donations? What if the word "Nixpkgs" gets banned tomorrow in your country? Should we rename the repository then?

My point is that these things depend entirely on the interpretation of the law. I am no expert in this and I assume you are not either (please correct me if I'm wrong). So let's not make any hasty decisions.

> The nixpkgs recipe must be changed immediately stop fetching from this upstream and fetch from an upstream that doesn't have these in the first place.

We can remove this package from Nixpkgs, I have no objections against that, even though I don't agree with your reasoning. However, I don't think that removing the option will benefit us in this situation at all, and I also don't think that it would be the right thing to do (as explained above).

> Imo nixpkgs unknowingly stepped into something bad with the source fetching. Let's undo that now, and only then start discussing how bad it actually was, if at all, and in what terms it can be re-introduced.

Let's first formalize this and ask the community. I'm willing to help and give my thoughts on this topic if you or someone else could draft an RFC.
