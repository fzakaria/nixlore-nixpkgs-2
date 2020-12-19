From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.24 -> 2.2.25
Date: Sat, 19 Dec 2020 13:11:06 +0000
Message-ID: <106400.c748473089@nixpkgs.nixlore.dev>
In-Reply-To: <106400@nixpkgs.nixlore.dev>
References: <106400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106400#issuecomment-748473089
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Noteworthy changes:
> 
> cd: Fix regression in 2.2.24 requiring gpg --card-status before signing or decrypting. [T5065]
> gpgsm: Using Libksba 1.5.0 signatures with a rarely used combination of attributes can now be verified. [T5146]

I'm seeing the regression mentioned and it is very annoying, so any efforts to get this into the next staging iteration would be much-appreciated.
