From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/mattermost: add secretFile option for declarative configs
Date: Wed, 02 Mar 2022 10:38:46 +0000
Message-ID: <117046.c1056774288@nixpkgs.nixlore.dev>
In-Reply-To: <117046@nixpkgs.nixlore.dev>
References: <117046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117046#issuecomment-1056774288
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a rebase to current master; it seems to work fine on my end, but since a lot has happened since I originally opened this PR and I can't claim to understand the module in its current state, testing by someone else would be important

@pinpox hm, that's interesting. It seems like it's trying to import a file `config.json` right next to the module, but I have no idea where it does that. You can try running it with `--impure` to disable pure evaluation mode and see if it works then, though that's obviously not a good solution …

Also, does anyone know why me pushing the rebase apparently led to github automatically closing the PR and someone else merging it before I could reopen it? Seems weird …
