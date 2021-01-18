From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Mon, 18 Jan 2021 18:15:57 +0000
Message-ID: <101445.c762404621@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-762404621
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you send the logs from the last good renewal of one of your certs? Also can you indicate:
- Whether you use one email/account for all certs or multiple accounts
- Whether /var/lib/acme and /tmp are on different file systems

Also you need to run `systemd-tmpfiles --create` if you blow away your whole /var/lib/acme
