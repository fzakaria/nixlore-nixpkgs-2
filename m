From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-utils: fix for python2.7
Date: Tue, 22 Dec 2020 23:55:53 +0000
Message-ID: <107415.c749841208@nixpkgs.nixlore.dev>
In-Reply-To: <107415@nixpkgs.nixlore.dev>
References: <107415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107415#issuecomment-749841208
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaik python2 has been dropped, apart from the few packages that we've been unable to migrate to python3, and hydra doesn't recurse into the python2 set anymore. We probably still accept unintrusive fixes for python2, but just fyi support seems to be long gone
