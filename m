From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sogo: Add support for SMTP-STARTTLS/SMTP-SSL
Date: Wed, 03 Jun 2020 10:52:26 +0000
Message-ID: <89390.c638118420@nixpkgs.nixlore.dev>
In-Reply-To: <89390@nixpkgs.nixlore.dev>
References: <89390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89390#issuecomment-638118420
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should merge this, because this seems like snake oil TLS without https://github.com/inverse-inc/sope/pull/52.
Actually, it seems like every IMAP+TLS connection sogo opens can be trivially man-in-the-middled, which is just great.

In our setup we're running stunnel in client mode for SMTP over TLS.
