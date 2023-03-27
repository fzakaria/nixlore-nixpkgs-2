From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: add secretFile option for declarative configs (again)
Date: Mon, 27 Mar 2023 18:49:05 +0000
Message-ID: <162479.c1485693935@nixpkgs.nixlore.dev>
In-Reply-To: <162479@nixpkgs.nixlore.dev>
References: <162479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162479#issuecomment-1485693935
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change seems fine to me, but the commit history has accumulated a lot of noise over time (sorry!). Can you just squash it down to a single commit?

done

> Also, I _think_ (but don't quote me on this) the `mkIf` is unnecessary [here](https://github.com/NixOS/nixpkgs/pull/162479/files#diff-3517cc8e7468615ccea52f1b8fb62377b14733d2e0a08ae5c7d390650402b57eR340), as `EnvironmentFile = null;` will do the right thing anyway.

I've just ran the tests with this, and you're right. I've removed it from the module.
