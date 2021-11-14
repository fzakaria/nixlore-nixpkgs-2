From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Sun, 14 Nov 2021 03:10:35 +0000
Message-ID: <145574.c968197087@nixpkgs.nixlore.dev>
In-Reply-To: <145574@nixpkgs.nixlore.dev>
References: <145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574#issuecomment-968197087
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you familiar with pam? / do you have experience with it

Only a couple basic changes to /etc/pam.d files. I think one time I swapped two entries after logging in took a long time, and another time I believe I added a keyword for some LDAP-related reason. I tried to make properly sure only empty lines were removed though, and my (limited) tests bear that out. I don't have flake support enabled, but if you have time to check using [your configuration](https://github.com/NixOS/nixpkgs/pull/145574#discussion_r748642001) that would be useful to make sure we don't deviate semantically.

Update: If you want to know why I did this, I watched [this video](https://www.youtube.com/watch?v=INjCiHUIjgg) and thought, "Hey, I've looked at PAM files before, I wonder what they're like in NixOS."
