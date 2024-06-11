From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Tue, 11 Jun 2024 11:43:29 +0000
Message-ID: <248547.c2160551636@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-2160551636
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jeff-hykin I'd rather we moved the `LD_AUDIT` discussion into a separate issue, e.g. [NixOS/bundlers#18](https://github.com/NixOS/bundlers/issues/18)

I'm not sure what it has to do with bundlers. I only mention the LD audit approach as a reason for blocking this PR. I agree it should eventually have its own discussion.

> @oxij would you like to team up on preparing the email to upstream?

Despite my stance on the PR, I do support you guys on emailing upstream. Let me know if you need more voices and I get some other people to chime in.


> neither this patch nor the LD_AUDIT-based approaches seem to solve the LD_LIBRARY_PATH/DT_RUNPATH priority issue in its entirety: we should pursue and explore both.

@SomeoneSerge I still think this is important to know for this PR and emailing upstream.
What cases don't they solve/dont solve well?
