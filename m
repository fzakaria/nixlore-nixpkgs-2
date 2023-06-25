From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Sun, 25 Jun 2023 10:47:45 +0000
Message-ID: <239201.c1606021174@nixpkgs.nixlore.dev>
In-Reply-To: <239201@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#issuecomment-1606021174
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> still not grokking why you are not just using userdbd+resolved on nixos (i.e. ship nss-resolve + nss-systemd wherever you include glibc), but whatever. doubling down on nscd in 2022/2023 is so backwards, folks. In particular because glibc falls back to local NSS when nscd doesn't react after a very shot time-out. Which makes it useless for your case.
>
> Anyway, apparently nixos will solve this. Closing here.
