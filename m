From: "kero0" <kero0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building system when adding services.xserver.enable=true
Date: Tue, 31 Aug 2021 11:38:00 +0000
Message-ID: <136224.c909155696@nixpkgs.nixlore.dev>
In-Reply-To: <136224@nixpkgs.nixlore.dev>
References: <136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136224#issuecomment-909155696
X-GitHub-Login: kero0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're both right. I had done my search for similar errors quite a few hours before I posted so when I found that pull request I didn't see anybody mention the error and so I thought I was having a different issue, but it probably is the same one now that I see they are having the same error.

It also probably is only working because of some cached build, which it shouldn't be since that means that as things stand now, my config only builds based off some state, i.e. commenting out parts of the config and building part of it then building the other part later.
