From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber: does not generate docs deterministically
Date: Fri, 19 Apr 2024 15:36:18 +0000
Message-ID: <230288.c2066824608@nixpkgs.nixlore.dev>
In-Reply-To: <230288@nixpkgs.nixlore.dev>
References: <230288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230288#issuecomment-2066824608
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I took a shot at it here https://github.com/NixOS/nixpkgs/pull/305335

Please feel free to amend or reopen as necessary, I'll be unavailable over the next couple of days.

Edit: tried building wireplumber on that PR's branch, but it failed building `python3.11-sphinx-rtd-theme`, due to a test.
