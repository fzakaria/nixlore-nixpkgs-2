From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of GitHub's CODEOWNERS feature (and replace it)
Date: Fri, 29 Oct 2021 13:25:02 +0000
Message-ID: <143441.c954742419@nixpkgs.nixlore.dev>
In-Reply-To: <143441@nixpkgs.nixlore.dev>
References: <143441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143441#issuecomment-954742419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the code that handles labels for PRs was recently moved from ofborg to a github action to make updating it easier and remove the requirement to redeploy ofborg. If I remember it correct that was the general direction to not overload ofborg with new, standalone features if possible.
