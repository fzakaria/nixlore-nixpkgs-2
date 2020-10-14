From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Wed, 14 Oct 2020 19:18:28 +0000
Message-ID: <97726.c708608321@nixpkgs.nixlore.dev>
In-Reply-To: <97726@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#issuecomment-708608321
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mentioned `~/.gpg-agent.conf` but for me (and by default) this file is located at `~/.gnupg/gpg-agent.conf`

That's my mistake. I am using `~/.gnupg/gpg-agent.conf`. 

> Do you have `$GNUPGHOME` set, i.e. is your GPG stuff somewhere other than `~/.gnupg`? If so, you'll need to set it in `~/.pam_environment` like it says [here](https://github.com/cruegge/pam-gnupg#environment-and-moving-gnupg)

No. Regular `~/.gnupg`.

> Sorry, I meant `~/.pam-gnupg`; I don't get anything in the journal about this pam module either, but it's definitely working for me.

Using `~/.pam-gnupg` now. Tried the subkey and the main key keygrips both. Tried using `noAutoStart = false;`, and `storeOnly = false;` and it didn't help. I suspect it's an issue with gdm..

That's as far as I can help. Sorry.
