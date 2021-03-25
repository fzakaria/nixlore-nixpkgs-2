From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pull request template: cleanup
Date: Thu, 25 Mar 2021 22:54:18 +0000
Message-ID: <117537.c807667071@nixpkgs.nixlore.dev>
In-Reply-To: <117537@nixpkgs.nixlore.dev>
References: <117537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117537#issuecomment-807667071
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CCing @edolstra who IIRC added the closure-size note to the template.

-----

Also, I'd like to note that IMHO there's a reason why `Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers` is in a comment above the checklist. And with that reasoning we could also get rid of the "did you run the VM tests"-note since the vast majority of packages here doesn't have VM tests.

Even with ignoring the platform-specific bullet points I can't remember a single PR I filed where I could checked all items.

> Not perfect, but I do think it's still important. Perhaps just add some text to made it less vague. Like as I mentioned, if applicable, or leave empty if you don't know if it exits

I fully agree with that. Happened to me a few times that someone (well mostly me in the cases I noticed :D) forgot to update a thing, so I actually like this note even though it could be made clearer for beginners. I'm wondering if we want to make the release-notes thing (yet) another item on the list to encourage people to write release notes *if* it makes sense.

Regarding the closure-size note: it's IMHO good that showing how to measure the impact is shown at such a prominent position and also helpful as a reminder to check it in some cases, especially for very low-level things where a blown-up closure is rather bad.

If people are actually having a bad time working with this list, we could also add more detailed explanations to our contribution guidelines for instance.
