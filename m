From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME Combination of rate limit and "account not registered"
Date: Fri, 11 Dec 2020 22:38:25 +0000
Message-ID: <106565.c743463672@nixpkgs.nixlore.dev>
In-Reply-To: <106565@nixpkgs.nixlore.dev>
References: <106565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106565#issuecomment-743463672
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah the account limit (of 5) persists for 24 hours or a week, I can't remember which right now.

3 hours, so not the biggest issue :)

@m1cr0man Now I understand what's going wrong! Maybe you want a `.target` for the account creation, separate from the cert generation?
