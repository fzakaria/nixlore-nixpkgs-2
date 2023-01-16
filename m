From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Mon, 16 Jan 2023 18:23:02 +0000
Message-ID: <208020.c1384419249@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1384419249
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


# The Promised Update

> I'll see what I can do in the team.

The team has not made a decision today to make the pragmatic choice to implement https://github.com/NixOS/nix/pull/6773 or a similar change in the short term. However, the good news is that we've had a productive and positive discussion about the stabilization of these experimental features, which makes me hopeful about the future of these features, albeit in the long term.

This also means that I have to make good on my implicit promise. (I guess I was hesitant to spell it out)

So the answer is that system handling won't change in the short term. I also see the reality that many people have committed to flakes as if they were stable. It would have been unfortunate to have people change their flakes shortly before Nix itself would vastly improve the situation, but that won't be the case for probably multiple months.

Things being what they are, I'll go ahead and allow incremental improvements to happen. We'll have a function that will be made obsolete. So be it, if it helps users today.

# So...

I'm reopening this PR to allow a hopefully temporary workaround to be added to the code that's already part of an experimental feature. Do not be surprised when it is deprecated. Or be positively surprised by the alternative.

:tada:
