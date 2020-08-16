From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libngspice: add darwin to platforms
Date: Sun, 16 Aug 2020 07:06:53 +0000
Message-ID: <95513.r468039434@nixpkgs.nixlore.dev>
In-Reply-To: <95513@nixpkgs.nixlore.dev>
References: <95513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95513#pullrequestreview-468039434
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for fixing the Darwin build! In these cases it's better to use `platforms.unix`, since it will make future support for other Unix systems easier.
