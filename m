From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: add option to use p11-kit
Date: Thu, 19 Nov 2020 17:14:25 +0000
Message-ID: <96763.c730516345@nixpkgs.nixlore.dev>
In-Reply-To: <96763@nixpkgs.nixlore.dev>
References: <96763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96763#issuecomment-730516345
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did all the applications linking to NSS use the bundled trust store that came with NSS?

I think so, certainly they aren't using the system wide store.

> I still wonder if there wouldn't be a better way to deal with this but I fear NSS doesn't really care much about system wide certs.

Probably not, red hat/fedora was in the same situation and p11-kit is what they came up with.
