From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] pythonPackages.cchardet: fix build on non-x86_64
Date: Wed, 09 Feb 2022 14:07:08 +0000
Message-ID: <158761.c1033797765@nixpkgs.nixlore.dev>
In-Reply-To: <158761@nixpkgs.nixlore.dev>
References: <158761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158761#issuecomment-1033797765
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat `pythonPackages` still refers to python2, `python3Packages` was probably intended. But the changes look innocent
