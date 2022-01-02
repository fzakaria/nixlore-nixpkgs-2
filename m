From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mattermost: add preferNixConfig option, plugin support, and tests
Date: Sun, 02 Jan 2022 00:45:11 +0000
Message-ID: <119200.c1003642952@nixpkgs.nixlore.dev>
In-Reply-To: <119200@nixpkgs.nixlore.dev>
References: <119200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119200#issuecomment-1003642952
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm

Good to know. Thanks, will do next time.

Nothing in the module is really 6.x _specific_ - I was able to change the version to 5.37.6 (latest ESR) and the smoke tests pass just fine. It's fine with me if we revert Mattermost to v5.37.6 and add a mattermost_6 package but still keep v5 as the default then. [Here's a PR](https://github.com/NixOS/nixpkgs/pull/153141) that does it.

re: the version - It doesn't complain if you suffix the version rather than prefixing it. I saw the same warning, and it was fixed by changing it to a suffix.
