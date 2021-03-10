From: "codybuell" <codybuell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat multiline.pl broken due to legacy Pod::Select being remove from perl
Date: Wed, 10 Mar 2021 17:24:13 +0000
Message-ID: <106506.c795775642@nixpkgs.nixlore.dev>
In-Reply-To: <106506@nixpkgs.nixlore.dev>
References: <106506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106506#issuecomment-795775642
X-GitHub-Login: codybuell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On OSX installing Pod::Parser with cpan did the trick:
```bash
brew install perl
cpan install Pod::Parser
```
