From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (ssh) authentication fails for root with empty password on netboot image
Date: Sat, 17 Apr 2021 14:10:17 +0000
Message-ID: <119710.c821828724@nixpkgs.nixlore.dev>
In-Reply-To: <119710@nixpkgs.nixlore.dev>
References: <119710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119710#issuecomment-821828724
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear to me yet if there is any way to enable extended logging for pam somewhere, or if there are other debugging techniques for this. The pamtester tool *is* packaged but that ~~basically only seems to tell you what is already visble in the sshd log.~~ also only says "Authentication failure" as well.
