From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Remove `python setup.py test` where used
Date: Sat, 29 May 2021 20:51:15 +0000
Message-ID: <124050.c850896960@nixpkgs.nixlore.dev>
In-Reply-To: <124050@nixpkgs.nixlore.dev>
References: <124050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124050#issuecomment-850896960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue is that by default, the hook gets ran. It just fails silently for most builds.
