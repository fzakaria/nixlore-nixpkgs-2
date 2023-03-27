From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: add secretFile option for declarative configs (again)
Date: Mon, 27 Mar 2023 13:06:29 +0000
Message-ID: <162479.c1485071754@nixpkgs.nixlore.dev>
In-Reply-To: <162479@nixpkgs.nixlore.dev>
References: <162479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162479#issuecomment-1485071754
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I _think_ (but don't quote me on this) the `mkIf` is unnecessary [here](https://github.com/NixOS/nixpkgs/pull/162479/files#diff-3517cc8e7468615ccea52f1b8fb62377b14733d2e0a08ae5c7d390650402b57eR340), as `EnvironmentFile = null;` will do the right thing anyway.

(Github is having a stroke, so I can't comment directly on the line)
