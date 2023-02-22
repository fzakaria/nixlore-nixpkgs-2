From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs: 14.21.2 -> 14.21.3, 16.19.0 -> 16.19.1, 18.14.0 -> 18.14.1, 19.6.0 -> 19.6.1
Date: Wed, 22 Feb 2023 09:49:55 +0000
Message-ID: <216771.c1439721096@nixpkgs.nixlore.dev>
In-Reply-To: <216771@nixpkgs.nixlore.dev>
References: <216771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216771#issuecomment-1439721096
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Do we usually send Node updates to master? I did my last change to Node on staging, maybe I shouldn't have?

Sorry for the delay. I think it's safe to send node updates to `master` since it's _just_ <1000 rebuilds and in some cases it just updates the shebang.
However, if you want to check whether a change doesn't cause a major breakage or you feel it's not urgent enough, you can send it to staging.
