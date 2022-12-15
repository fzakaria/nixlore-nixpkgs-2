From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: detect duplicate modules
Date: Thu, 15 Dec 2022 12:30:55 +0000
Message-ID: <206061.c1352992531@nixpkgs.nixlore.dev>
In-Reply-To: <206061@nixpkgs.nixlore.dev>
References: <206061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206061#issuecomment-1352992531
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we can't use `lib.warn` because of `NIX_ABORT_ON_WARN`
