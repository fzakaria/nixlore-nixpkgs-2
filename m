From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Thu, 09 Feb 2023 19:33:57 +0000
Message-ID: <213403.c1424709003@nixpkgs.nixlore.dev>
In-Reply-To: <213403@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#issuecomment-1424709003
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python section of the manual says
> Test dependencies are considered build-time dependencies and passed to nativeCheckInputs. 

I agree that this case is borderline and it puzzles me as well, but historically what was `checkInputs` was moved from `buildInputs` to `nativeBuildInputs` specifically for python so there is probably a good reason.
