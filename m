From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban cannot send mail
Date: Tue, 01 Feb 2022 18:34:08 +0000
Message-ID: <156480.c1027161024@nixpkgs.nixlore.dev>
In-Reply-To: <156480@nixpkgs.nixlore.dev>
References: <156480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156480#issuecomment-1027161024
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please have a look at the PR https://github.com/NixOS/nixpkgs/pull/157364. It adds the options `mail.enable`, `mail.destemail` and `mail.sender`. The description of `mail.enable` also mentions the security implications. I feel it's a sensible compromise between a service that looks broken to a user, and relaxing systemd hardening unconditionally.
