From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/update-users-groups: let hashedPassword take precedence over initialHashedPassword
Date: Thu, 23 Feb 2023 09:08:29 +0000
Message-ID: <209606.r1310857517@nixpkgs.nixlore.dev>
In-Reply-To: <209606@nixpkgs.nixlore.dev>
References: <209606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209606#pullrequestreview-1310857517
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change seems reasonable from a UX standpoint and the code looks good as well.

The only nit I have (but I am aware how annoying these kinds of requests are) is that it would be nice if the NixOS options would somehow document this. Something like `Takes precedence over X` and/or `Overridden by X` would make it intuitive **and** documented in case people wonder ;)

Reviewed-by: dasJ <dasJ@users.noreply.github.com>
