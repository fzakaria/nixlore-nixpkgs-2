From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Fri, 02 Apr 2021 19:19:47 +0000
Message-ID: <118109.c812674405@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109#issuecomment-812674405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would you also discourage the usage of tools such as nixpkgs-update?

No, that is commonly used but does not package new repositories from GitHub.

> Also, I think it is reasonable to expect a PR reviewer to actually checkout the given branch and run a quick test of the plugins being added

Not really because then we would come to an instant halt and the backlog would explode especially with each nodePackages update.

If we are not mass adding all repos that have this tag it should be fine I guess.
