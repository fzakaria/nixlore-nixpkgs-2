From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: extend check redirects
Date: Mon, 04 Sep 2023 18:41:15 +0000
Message-ID: <238846.c1705612090@nixpkgs.nixlore.dev>
In-Reply-To: <238846@nixpkgs.nixlore.dev>
References: <238846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238846#issuecomment-1705612090
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's really the same thing: yes, can *try* to reference any path on the machine, but they won't work because of the sandbox (even if build==host). The paths essentially must be in the store.
The only difference is that in the other PR you have a proper option to define more links, here you do that with a piece of shell script in `preCheckRuleset`.
