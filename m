From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] PHP should be compiled with ZTS or not ?
Date: Sat, 22 Jan 2022 17:03:37 +0000
Message-ID: <154774.c1019309827@nixpkgs.nixlore.dev>
In-Reply-To: <154774@nixpkgs.nixlore.dev>
References: <154774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154774#issuecomment-1019309827
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovek323 Thanks for your input !

@jtojnar how about making 2 packages:
- `php`: This would be the default PHP package, without `apxs2support` and `NTS`
- `php-apache`:  This would be the PHP package, with `apxs2support` and `ZTS`

WDYT?
