From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sat, 29 Oct 2022 22:45:43 +0000
Message-ID: <198470.c1296008196@nixpkgs.nixlore.dev>
In-Reply-To: <198470@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#issuecomment-1296008196
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hate this, but we probably don't really have another choice. Or rather, I don't see how using `openssl_3` and enabling legacy ciphers is better. Let's just hope upstream manages to fix this sometime soon.
> 
> What we _could_ do is make this an option and add it to the release notes. That's probably not a better solution either.
> 
> I'd love to get some more opinions from some nixos nextcloud and php people.

We can get this behind a flag to be fair and let people enable it _when they need it_ plus letting people who really want server side encryption complain.
