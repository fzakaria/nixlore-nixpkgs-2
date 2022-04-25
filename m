From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: drop
Date: Mon, 25 Apr 2022 09:26:30 +0000
Message-ID: <170035.c1108317643@nixpkgs.nixlore.dev>
In-Reply-To: <170035@nixpkgs.nixlore.dev>
References: <170035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170035#issuecomment-1108317643
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even assuming the premise of this PR is correct, the implementation isn't:
- it does not add a `throw` alias
- It does not remove the module
- The package still builds
- The maintainers still respond, they just seem to have been busy with other stuff for a while
- The changelog doesn't mention the removal
