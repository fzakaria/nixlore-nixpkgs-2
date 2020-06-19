From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: mpg321-0.3.2: 1 advisory [5.5]
Date: Fri, 19 Jun 2020 18:58:58 +0000
Message-ID: <90912.c646817836@nixpkgs.nixlore.dev>
In-Reply-To: <90912@nixpkgs.nixlore.dev>
References: <90912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90912#issuecomment-646817836
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the mpg321 package in release-20.03 and master are unaffected by this since it is already patched with Debian's `handle_illegal_bitrate_value.patch` which should resolve the issue, see https://security-tracker.debian.org/tracker/CVE-2019-14247.
