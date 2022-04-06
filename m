From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: update all packages
Date: Wed, 06 Apr 2022 16:48:03 +0000
Message-ID: <167375.c1090484758@nixpkgs.nixlore.dev>
In-Reply-To: <167375@nixpkgs.nixlore.dev>
References: <167375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167375#issuecomment-1090484758
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly, pjproject 2.11.1 and pjproject 2.12 now exist. Are these used in any asterisk version yet?
No, but the next release of Asterisk will have 2.12 (https://gerrit.asterisk.org/c/asterisk/+/18114). But Asterisk backported the necessary security patches.

I also added aliases for the removed packages.
