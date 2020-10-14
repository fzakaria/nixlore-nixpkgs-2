From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Wed, 14 Oct 2020 14:24:49 +0000
Message-ID: <97726.c708438534@nixpkgs.nixlore.dev>
In-Reply-To: <97726@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#issuecomment-708438534
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I meant `~/.pam-gnupg`; I don't get anything in the journal about this pam module either, but it's definitely working for me.

Do you have `$GNUPGHOME` set, i.e. is your GPG stuff somewhere other than `~/.gnupg`? If so, you'll need to set it in `~/.pam_environment` like it says [here](https://github.com/cruegge/pam-gnupg#environment-and-moving-gnupg)

You mentioned `~/.gpg-agent.conf` but for me (and by default) this file is located at `~/.gnupg/gpg-agent.conf`
