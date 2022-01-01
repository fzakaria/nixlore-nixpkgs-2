From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: start after network is online
Date: Sat, 01 Jan 2022 12:00:14 +0000
Message-ID: <153052.c1003547675@nixpkgs.nixlore.dev>
In-Reply-To: <153052@nixpkgs.nixlore.dev>
References: <153052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153052#issuecomment-1003547675
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, it should be able to cope with network failures.

Looks like there is actually an issue for this, slackhq/nebula#486, and a patch, slackhq/nebula#548.

After the points you've made, I think that this PR is not a solution and a fix should be implemented upstream, so I'm going to close this myself.
