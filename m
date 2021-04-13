From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt a convention for a *persistent* mutable systemd unit directory.
Date: Tue, 13 Apr 2021 11:17:26 +0000
Message-ID: <119306.c818656506@nixpkgs.nixlore.dev>
In-Reply-To: <119306@nixpkgs.nixlore.dev>
References: <119306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119306#issuecomment-818656506
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about letting the user pick and supply the value? I'm trying to understand the problem with that. We're talking about a minority of nixos users, I'm not sure what the problem with adding 1 additional path is 🤷‍♂️ 

You could even let a module control this... I bet that is what @svanderburg will do, eliminating the need for what you're suggesting is his case.
