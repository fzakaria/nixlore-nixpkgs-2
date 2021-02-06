From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam -> use NixOS suid unix_chkpwd wrapper
Date: Sat, 06 Feb 2021 05:12:24 +0000
Message-ID: <106285.c774401397@nixpkgs.nixlore.dev>
In-Reply-To: <106285@nixpkgs.nixlore.dev>
References: <106285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106285#issuecomment-774401397
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooops. I forgot about this.... 

After a bit more research into what `unix_chkpwd` actually does, it is only suitable for:
  - a user checking their own passwd
  - root checking a password

This doesn't do what I want; I'll have to figure something else out. Closing.
