From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pretendard: init at 1.3.0
Date: Wed, 18 May 2022 18:17:39 +0000
Message-ID: <173281.c1130350863@nixpkgs.nixlore.dev>
In-Reply-To: <173281@nixpkgs.nixlore.dev>
References: <173281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173281#issuecomment-1130350863
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretendard is statically serving pre-built font files within the repository, version controlled. (same as GitHub Release assets)

In my opinion, when builing from source, there is a small chance that the font output will be slightly different from the actual Pretendard font being served.

So I expect it to be faster (package management, and package build from source), safe and accurate to use the font files provided as assets in the GitHub Release.
