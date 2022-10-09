From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cc-wrapper: generating compile_commands.json using cc-wrapper
Date: Sun, 09 Oct 2022 19:46:54 +0000
Message-ID: <192694.c1272615131@nixpkgs.nixlore.dev>
In-Reply-To: <192694@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694#issuecomment-1272615131
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After at first being confused what this is supposed to be about and then reading the linked Discourse thread, this *seems* like a valuable addition.

Once someone approves technical fitness, please ping me for a review of the user-facing documentation. I can't promise to take a lot of time or be very quick, but I really would like this to be at least reasonably good and fear that otherwise it will be quite useless to the uninitiated.

Sorry if this sounds harsh - I really appreciate your contribution! But I can't even quickly make constructive comments without a few basic preconditions:

- use one sentence per line in markdown, then one can make suggestions directly or ask questions about individual statements.
- link every term you use that is defined in this manual to the respective definition, and link  specialist technical terms to authoritative definitions. otherwise users (and reviewers like me, who don't know all the context but can judge if they understand what you try to convey, as a proxy for future users) will be lost immediately and won't be able to make use of your otherwise useful feature
- I seriously don't understand the description of what the thing does, and the example doesn't help. Please run this against someone who knows software development but not the thing you're trying to describe, and answer all questions specific to the problem that the person raises in the manual section. This may be a lot of work. But just as you test your code, you have to test your documentation - before handing it in for review.

Usually I'd jump in as a test subject, but there's only so much I can do in a day, and this topic is too far away from my current priorities. And yet, I would veto merging this PR before documentation is in a state that is worthwhile to discuss in more detail.
