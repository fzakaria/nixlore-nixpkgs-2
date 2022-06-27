From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python applications propagate python and messes up PATH
Date: Mon, 27 Jun 2022 09:52:52 +0000
Message-ID: <170887.c1167139908@nixpkgs.nixlore.dev>
In-Reply-To: <170887@nixpkgs.nixlore.dev>
References: <170887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170887#issuecomment-1167139908
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I've opened https://github.com/NixOS/nixpkgs/pull/179318 . Feel free to push directly to the branch if you are not happy with phrasing.
While writing the PR, I wondered if we could not have the propagatedBuildInputs be appended to the PATH rather than prepended ?
