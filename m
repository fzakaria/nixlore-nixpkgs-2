From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSSD Login Failed
Date: Thu, 21 Oct 2021 12:55:29 +0000
Message-ID: <94744.c948587417@nixpkgs.nixlore.dev>
In-Reply-To: <94744@nixpkgs.nixlore.dev>
References: <94744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94744#issuecomment-948587417
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if anyone is still suffering from this issue or not, but I *believe* adding this to your configuration might resolve the problem:
```
security.pam.services.systemd-user.makeHomeDir = true;
```
