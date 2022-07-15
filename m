From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: fix parallel make
Date: Fri, 15 Jul 2022 11:25:39 +0000
Message-ID: <174473.c1185451355@nixpkgs.nixlore.dev>
In-Reply-To: <174473@nixpkgs.nixlore.dev>
References: <174473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174473#issuecomment-1185451355
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ericson2314 what do you think?
> 
> I am really unsure how this will interact with hydra.

Feedback from someone familiar with the Hydra build farm (and its load problems) is absolutely needed here. To be clear: from what I can judge here, this certainly will have a  non-negligible impact on the Hydra load patterns.
