From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace PolyMC with successor: RE
Date: Thu, 27 Apr 2023 17:15:44 +0000
Message-ID: <228565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228565
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm a nixpkgs maintainer of PrismLauncher and the person who PRed to replace PolyMC with PrismLauncher.

Hi.

>We replaced PolyMC due to the risk it poses as a project that downloads code at runtime with metadata controlled (without any package update or way that someone running PolyMC can vet the changes) by a maintainer who suddenly removed all other maintainers from the project.

But the original PolyMC, current PolyMC and the fork Prism, both did this in the past and do this now. There are no risk increase as there are no facts about malicious activity. If there is proven malicious activity: stealing keys, installing malware, spyware and so on - then the software should be booted. But there are none.

I think you confuse it with a perceived risk, but its from psychological field. For the same reason, people involved in non-technical conflict forked a project as they feel they can't trust the other party.  This is understandable, but the trust choices for people of one group does not translate global trust.

Using technical malicious activities (commonly "hacking", "hacking activity", "hack tools") , regardless by what group and for what purpose, does translate into global (dis-)trust.

I believe you are confusing personal mis-trust with global based on technical evidence. Possibly you are personally involved in conflict.

>> by a maintainer who suddenly removed all other maintainers from the project.

I have read the few bugs on PolyMC and this is also not correct. I think the correct timeline is this: 
- for reasons unknown to me, PolyMC all-time root and project owner for some reason decided to remove parts of Code of Conduit evolved around non-technical topic (social preferences).
- quite some community members, including high-ranking openly and offensively rebelled.
- PolyMC all-time root understood that as a blocker for (sub-)ordination and effectively "fired" portion of community. I see the similarity of this happening in many companies, people being fired due to "different viewpoints" and "lack of understanding" and very often without specifying the reason / being blocked to tell it under NDA.
- blocked people forked own project.


> We believe this is an intolerable risk in the supply chain (effectively RCE if the maintainer willed it) and additionally that not removing the package would lead to people using it without being aware of the risks.

Which technical risks and who are we, please? I think the correct act here would be to link the people using PolyMC into direct evidence, so that people themselves can draw consequences and decide whom to trust and how to proceed.

Until now there has been no technical malicious activity from PolyMC project.

> If you'd still like to run PolyMC, you are welcome to [override the src attribute of our package](https://nixos.wiki/wiki/Overlays#Overriding_a_version), but we won't be maintaining it in nixpkgs.

PolyMC has instructions on the website, that include installation on NixOS. Overriding won't help here much I think, because the projects may drift apart (which is natural).

If you have been a maintainer of PolyMC in NixOS and decided to drop it and switch to the fork Prism, regardless of your motivation (I believe you don't need any, its free software) - this does not translate into dropping of PolyMC, let alone - blocking it.

> I'm aware this isn't the resolution you wanted, but we're not going to reinstate PolyMC. Please, both of you, stop arguing in the issue comments.

The resolution I wanted was actually:
1) more accurate information about what happened, ideally with links to archived discussions, so people using the software decide what software to use for themselves
2) Prism fork in NixOS (which happened)
3) PolyMC in NixOS unmaintained or switching maintainers (it was dropped instead)
4) block of any project in NixOS that engages into technical warfare/malware (PolyMC doesn't fall into this area, previously or currently)

Given that it has been resolved the way it has been resolved, rewinding is possible, but is basically on the shoulders/conscience of NixOS curators, keyword "professionalism".

> Please, both of you, stop arguing in the issue comments.

We were not arguing: I posted my opinion of the subject, Derpford responded with his opinion. After exchanging arguments, I commented that this case was resolved in a terrible way and is basically done for me. Derpford preferred to continue discussion thus I continued responding. At some point we posted diametrically opposed opinions, where it ended and which is pretty normal thing.

Neither of us tried to convince the other with force or badwording, so it puzzles me why this was attributed as "heated discussion". 

Posting the comment and then closing the thread is not really nice, as your opponent has no chance to respond to that. This is behavior is normally used in law enforcement / penitentiary system, I believe this is wrong way to communicate in development as this contributes towards a non-transparent, prejudiced society (the way I see it).

I am not sure what happens to both projects in the future, nevertheless I wish you good luck coding. Best

Reply to https://github.com/NixOS/nixpkgs/issues/196480#issuecomment-1523181235_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228565
