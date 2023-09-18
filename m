From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.debugpy: 1.6.7.post1 -> 1.8.0
Date: Mon, 18 Sep 2023 15:09:06 +0000
Message-ID: <255379.c1723651815@nixpkgs.nixlore.dev>
In-Reply-To: <255379@nixpkgs.nixlore.dev>
References: <255379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255379#issuecomment-1723651815
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kira-bruneau Thanks for your deep research! I'm disabling that test.

When checking the diff between 1.6.7.post1 and 1.8.0, I saw a lot of setuptools removal, so I removed it from this package. After double-checking it, looks like they only removed it from tests, so I'm adding back setuptools.
