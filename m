From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase no longer builds on x86_64-darwin with zlib 1.2.12
Date: Thu, 07 Apr 2022 21:18:30 +0000
Message-ID: <167708.c1092208577@nixpkgs.nixlore.dev>
In-Reply-To: <167708@nixpkgs.nixlore.dev>
References: <167708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167708#issuecomment-1092208577
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the perspective of a person without any Apple devices, testing darwin stuff is quite hard, even though @OfBorg builds work nowadays, at least for small rebuilds.  Some people get even annoyed by having to deal with darwin-specific issues, and I have sympathy for that.

The zlib update in particular fixes quite a severe security problem.  I certainly would not want to delay that on Linux (or even on Darwins) because of this qtbase regression.
