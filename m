From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dirsearch: init at 0.4.3
Date: Tue, 13 Sep 2022 18:03:00 +0000
Message-ID: <191097.c1245771376@nixpkgs.nixlore.dev>
In-Reply-To: <191097@nixpkgs.nixlore.dev>
References: <191097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191097#issuecomment-1245771376
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to build and run it, but there are certain issues:

1. When the program is running, it outputs a warning:
`RequestsDependencyWarning: urllib3 (1.26.11) or chardet (5.0.0) doesn't match a supported version!`
2. Tests are disabled because they throw an error:
`TypeError: DynamicContentParser.__init__() missing 4 required positional arguments: 'requester', 'path', 'firstPage', and 'secondPage'`
3. Install phase was overridden because of `"[....]/nix-support/setup-hook: line 13: pushd: dist: No such file or directory"` error.
