From: "maratbn" <maratbn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logic for configuring the WordPress service appears to be missing password-propagation to MySQL
Date: Sun, 19 Dec 2021 05:59:20 +0000
Message-ID: <125318.c997334875@nixpkgs.nixlore.dev>
In-Reply-To: <125318@nixpkgs.nixlore.dev>
References: <125318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125318#issuecomment-997334875
X-GitHub-Login: maratbn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mohe2015,

Sorry, I bumped into this issue several months ago, and submitted the simple PR #125329 that needs to be redone based on the feedback.

I also recall that when I started testing the socket authentication, it was not working each time in the way I expected, which led me to suspect that there may be another bug involved. I wanted to understand what was happening first before submitting additional PRs, but unfortunately as I started investigating a bunch of high priority issues diverted my attention.

So still planning to investigate, but it may be a while.

For now closing this bug report as my main question has been answered and what I was specifically asking about does not appear to be a bug.
