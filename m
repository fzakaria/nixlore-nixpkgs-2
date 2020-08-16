From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSSD Login Failed
Date: Sun, 16 Aug 2020 12:41:32 +0000
Message-ID: <94744.c674521915@nixpkgs.nixlore.dev>
In-Reply-To: <94744@nixpkgs.nixlore.dev>
References: <94744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94744#issuecomment-674521915
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Rudi9719 thanks for the snippet. I fear we can't currently turn this into a VM test, as we'd need a LDAP server with some users.

Maybe it's time to revive `nixosTests.ldap`, which got removed in https://github.com/NixOS/nixpkgs/pull/87004, which could nicely add a test case for this.

@Mic92 @Ekleog, could you find some time for this?
