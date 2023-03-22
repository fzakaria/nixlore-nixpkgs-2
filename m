From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 11:42:12 +0000
Message-ID: <222376.c1479406779@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1479406779
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we are building from source, it might be interesting to explore how we can scan the github tags on all the providers instead of querying the registry. That way it reduces the number of branches in the update code, and we could start supporting more registries.

Honestly I think is is a bit of a policy change since the beginning of last year when we removed providers that weren't on the registry.

@zimbatm If you want to move forward with this idea do you want to take over as maintainer/codeowner? (including the auto updates)
