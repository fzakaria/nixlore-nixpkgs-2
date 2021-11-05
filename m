From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix unsafe concatenation of $LD_LIBRARY_PATH, round 2
Date: Fri, 05 Nov 2021 00:28:07 +0000
Message-ID: <144671.c961535549@nixpkgs.nixlore.dev>
In-Reply-To: <144671@nixpkgs.nixlore.dev>
References: <144671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144671#issuecomment-961535549
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes LGTM

How do you feel about using addToSearchPath where possible? Long term, I think encouraging use of a safe helper function will be easier than enforcing this relatively esoteric bash syntax.
