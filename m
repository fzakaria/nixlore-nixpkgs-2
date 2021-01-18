From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Mon, 18 Jan 2021 18:30:44 +0000
Message-ID: <101445.c762411154@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-762411154
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man The services have been failing long enough where I no longer have logs that go back that far.  As far as accounts go, I use one email address across all of my certs.

Using `systemd-tmpfiles` was the missing piece that I needed.  I was able to recreate the certs on one of my servers successfully.  I'll start working on the other servers next.

Thank you for your quick response.
