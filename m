From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stale bot: TL;DR
Date: Wed, 14 Oct 2020 08:26:36 +0000
Message-ID: <100462.c708245740@nixpkgs.nixlore.dev>
In-Reply-To: <100462@nixpkgs.nixlore.dev>
References: <100462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100462#issuecomment-708245740
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current text is an imposition on the reader, reformulate to make it short, concise and useful.

Doesn't this PR make the message left on issues *longer*? According to the diff it replaces ~164 words by ~313. In the interest of brevity it's probably best to leave out lines like "So it is my most undesired pleasure to be explicit about it:". Or advice like "5. As in all open source projects, though, by far your best option is to submit a Pull Request that addresses this issue" which is true but not super useful, since if the submitter had the ability to fix the issue, they probably would have done so already.

I'm not sure a "never-stale" label is a good idea. It just means that eventually we're going to need a bot to clean up the never-stale issues...
