From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: Use gitMinimal instead of git to reduce download size
Date: Fri, 21 Oct 2022 14:26:09 +0000
Message-ID: <196991.c1287042385@nixpkgs.nixlore.dev>
In-Reply-To: <196991@nixpkgs.nixlore.dev>
References: <196991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196991#issuecomment-1287042385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have a normal git already installed this will actually increase system closure size because then you have both installed. gitMinimal is more useful when being used inside of nixpkgs fetchers and similar.

@Mic92 Isn't this git also used in the review shell? If so we can't change this because then we would be missing git ssh support.
