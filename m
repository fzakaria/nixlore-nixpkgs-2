From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Tue, 15 Sep 2020 03:24:06 +0000
Message-ID: <97996.c692439424@nixpkgs.nixlore.dev>
In-Reply-To: <97996@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#issuecomment-692439424
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drewrisinger that's only if it's a python application, if he still needs python2 to work, this is the correct method. We do it for packages such as numpy.
