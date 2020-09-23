From: "bwolf" <bwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow openfortivpn to be used on Darwin
Date: Wed, 23 Sep 2020 19:49:07 +0000
Message-ID: <94895.c697935542@nixpkgs.nixlore.dev>
In-Reply-To: <94895@nixpkgs.nixlore.dev>
References: <94895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94895#issuecomment-697935542
X-GitHub-Login: bwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem with this is, although merged: the package depends on ppp which is not supported on macOS? The "Software" openfortivpn still works with the system ppp daemon(as it is designed to).
