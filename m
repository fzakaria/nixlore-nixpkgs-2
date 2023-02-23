From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/update-users-groups: let hashedPassword take precedence over initialHashedPassword
Date: Thu, 23 Feb 2023 11:33:38 +0000
Message-ID: <209606.c1441606092@nixpkgs.nixlore.dev>
In-Reply-To: <209606@nixpkgs.nixlore.dev>
References: <209606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209606#issuecomment-1441606092
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only nit I have (but I am aware how annoying these kinds of requests are) is that it would be nice if the NixOS options would somehow document this. Something like `Takes precedence over X` and/or `Overridden by X` would make it intuitive **and** documented in case people wonder ;)

That's fair! I did consider this as a good idea, but I was feeling a tad lazy at the time I wrote this PR

I'll see if I can adjust the option descriptions later today to clarify precedence
