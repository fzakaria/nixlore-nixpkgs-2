From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.cryptography*: pin at 2.9.2
Date: Fri, 07 Aug 2020 17:21:37 +0000
Message-ID: <94852.c670623292@nixpkgs.nixlore.dev>
In-Reply-To: <94852@nixpkgs.nixlore.dev>
References: <94852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94852#issuecomment-670623292
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I believe the wheel will build and install, but where I noticed it was the `werkzeug` package, which tried to link against it, and headers from the cryptography package cause an error to be thrown.
