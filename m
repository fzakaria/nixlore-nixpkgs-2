From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Sun, 31 Jan 2021 18:37:03 +0000
Message-ID: <101445.c770428405@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-770428405
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rkoe FYI I had to patch https://github.com/NixOS/nixpkgs/pull/106857 in my local nixpkgs, backup/remove `/var/lib/acme`, run `systemd-tmpfiles --create` and run the service to finally get it to work.
