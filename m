From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.6.4p1 -> 6.7.0p1
Date: Sat, 23 May 2020 15:48:14 +0000
Message-ID: <88640.c633080274@nixpkgs.nixlore.dev>
In-Reply-To: <88640@nixpkgs.nixlore.dev>
References: <88640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88640#issuecomment-633080274
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing the changelog, I'm not sure whether this should be backported — I've asked `#opensmtpd` to know whether the security vulnerabilities listed in the middle of the bugfixes are qualified or just preventive fixes; if they're just preventive I'd say the backport breakage risk is probably too high, but if there's a security vulnerability then there's no choice but to do the backport.
