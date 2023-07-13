From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.10.4_=E2=86=92_2.11.4?=
Date: Thu, 13 Jul 2023 11:12:28 +0000
Message-ID: <241700.c1634056630@nixpkgs.nixlore.dev>
In-Reply-To: <241700@nixpkgs.nixlore.dev>
References: <241700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241700#issuecomment-1634056630
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, this appears to have made `perl5.36.0-XML-LibXML` fail a few new tests:

https://github.com/NixOS/nixpkgs/issues/243214

I don't know much about XML (or Perl, really), but I would like to be able to run the nixos-vm tests again, and they depend on `perl5.36.0-XML-LibXML` via `grub`.

Can you suggest a course of action?  Does it look safe to disable/ignore the newly-failing tests in `perl5.36.0-XML-LibXML`?

Thanks,
