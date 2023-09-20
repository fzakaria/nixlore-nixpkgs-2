From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-23.05] chromium,ungoogled-chromium,chromedriver: 116.0.5845.187/96 -> 117.0.5938.88
Date: Wed, 20 Sep 2023 10:33:55 +0000
Message-ID: <255696.c1727458077@nixpkgs.nixlore.dev>
In-Reply-To: <255696@nixpkgs.nixlore.dev>
References: <255696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255696#issuecomment-1727458077
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently in favor of simply reverting this change for the time being.

Chromium takes hours to build on my hardware and since this is a channel blocker, I don't feel like we have time for this.
Thankfully, those are only medium-severity CVE.

I'll still try to resolve this and if I succeed, I'll create another PR.

Is this fine with you @vcunat? :)
