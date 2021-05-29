From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.selectors34: drop
Date: Sat, 29 May 2021 20:52:48 +0000
Message-ID: <124897.c850897136@nixpkgs.nixlore.dev>
In-Reply-To: <124897@nixpkgs.nixlore.dev>
References: <124897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124897#issuecomment-850897136
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should retain the file, so the python2Packages still has a reference to it.

When pruning the python2 packages, we should then clean it up.
