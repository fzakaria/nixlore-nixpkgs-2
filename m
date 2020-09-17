From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: fix systemd start rate-limits
Date: Thu, 17 Sep 2020 01:33:28 +0000
Message-ID: <97512.r490183963@nixpkgs.nixlore.dev>
In-Reply-To: <97512@nixpkgs.nixlore.dev>
References: <97512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97512#pullrequestreview-490183963
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I guess so! This fixes #45785, arguably.

Great! +1 for me on the change (but I cannot test the change to each of the services, so just +1'ing the approach).

Optionally: Would you also be up for implementing this note from #45785 that makes any further incorrect use of the deprecated field an evaluation warning?

> * [ ] We should probably also try and make usage of `StartLimitInterval` in the old section emit a warning when it's used, as having it in the new section has [benefits](https://github.com/NixOS/nixpkgs/issues/45786#issuecomment-440091879)

Reviewed-by: nh2 <nh2@users.noreply.github.com>
