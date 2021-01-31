From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Sun, 31 Jan 2021 21:07:53 +0000
Message-ID: <101445.c770451117@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-770451117
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rkoe FYI I had to patch #106857 in my local nixpkgs, backup/remove `/var/lib/acme`, run `systemd-tmpfiles --create` and run the service to finally get it to work.

This doesnt make sense. I removed all tmpfiles usage in #106857 so that couldn't have an impact on any resolution. However, if that patch does solve the issue then I will look into getting a backport merged
