From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Wed, 22 Mar 2023 03:18:36 +0000
Message-ID: <222376.c1478865766@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478865766
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if I were to break out the GitHub packages into a "terraform-providers-github" folder and have a separate script and workflow for them that I maintain and not touch your update script at all? We'd lose the benefit of having it all in one place, but I could maintain it independently and you wouldn't have to worry about bugs in my code breaking existing TFC packages.

This wouldn't actually change anything, they'd still need to use mkProvider so they can be in the `terraform-provider` namespace.

Offering to maintain it is appreciated but doesn't change that _I'd_ still have to maintain it regardless as couldn't make changes to one and not the other.
