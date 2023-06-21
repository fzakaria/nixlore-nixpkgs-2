From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Wed, 21 Jun 2023 18:23:23 +0000
Message-ID: <232963.c1601364188@nixpkgs.nixlore.dev>
In-Reply-To: <232963@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#issuecomment-1601364188
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius both 1.26 and 1.27 are still vulnerable at the point of this merge. 1.26.5 (pending in https://github.com/NixOS/nixpkgs/pull/239030) and 1.27.2 (no PR yet) fix:
- https://nvd.nist.gov/vuln/detail/CVE-2023-27561
- https://nvd.nist.gov/vuln/detail/CVE-2023-25809
- https://nvd.nist.gov/vuln/detail/CVE-2023-28642
