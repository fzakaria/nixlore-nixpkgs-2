From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugfix/bitcoind-enable
Date: Thu, 19 Oct 2023 17:46:56 +0000
Message-ID: <259765.c1771447901@nixpkgs.nixlore.dev>
In-Reply-To: <259765@nixpkgs.nixlore.dev>
References: <259765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259765#issuecomment-1771447901
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a slight chance that it might break some users configs, which are using a `bitcoind` service but don't have `enable` set to `true`.

I think it doesn't hurt to add it to the release notes, for that potential one or two people who did this.
