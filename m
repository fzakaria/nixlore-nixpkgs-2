From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 8.0 removal
Date: Sun, 11 Jun 2023 17:11:12 +0000
Message-ID: <224505.c1586250527@nixpkgs.nixlore.dev>
In-Reply-To: <224505@nixpkgs.nixlore.dev>
References: <224505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224505#issuecomment-1586250527
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP 8.0 will be removed before 23.11 branch off as it will be end of life by then.

> Ideally, we'd also only mark it broken when lib.isInOldestRelease 2305 which would "automatically" happen before branch-off of 23.11.

It's the packages that are broken not PHP itself, marking the packages directly is the way to go IMO. It's also make things clear and put them on the path of removal if upstream cannot maintain them to a maintained version of PHP.
