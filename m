From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: fix source hashes for 16.7.6
Date: Sun, 06 Aug 2023 02:52:38 +0000
Message-ID: <246071.c1666688488@nixpkgs.nixlore.dev>
In-Reply-To: <246071@nixpkgs.nixlore.dev>
References: <246071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246071#issuecomment-1666688488
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current commit message is

>balena-cli: 16.7.5 -> 16.7.6

which implies the `version` was updated. Which is not correct technically.

More correct would be something like:

>balena-cli: fix source hashes
