From: "toloveru" <toloveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: fatal SSL Error: "The Certificate has expired"
Date: Sat, 22 Jul 2023 17:30:25 +0000
Message-ID: <240606.c1646635350@nixpkgs.nixlore.dev>
In-Reply-To: <240606@nixpkgs.nixlore.dev>
References: <240606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240606#issuecomment-1646635350
X-GitHub-Login: toloveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the certificates themselves, it's possible that the iOS application only has a certificate validity of 2 years. Meanwhile the Linux application appears to have a validity of 10 years (at least on Debian). I don't know when exactly I purchased my iPhone anymore, but it may be older than the key on my Linux box. The certificate on my Linux box had a validity from 2021-07-19 until 2031-07-19. It appeared to thus still be valid, but the elapsed validity period of 2 years and 3 days seemed very peculiar to me. In the last 3 days, I don't remember using KDE Connect either. So it may be a matter of 2 years exactly. Granted, I purchased my iPad much later, and that one exhibited the same issue. My Android phone meanwhile didn't have KDE Connect installed until today.
