From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 12 Dec 2023 21:47:18 +0000
Message-ID: <225513.r1778484893@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#pullrequestreview-1778484893
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docs are very well-written, but please reformat to one sentence per line. There is a [style guide on nix.dev](https://nix.dev/contributing/documentation/style-guide#markup-and-source) which the docs team applies to all documentation we review. :+1:

Side note: I'm not a fan of `withPackages [ "strings" ]`, but I have no say here and likely this is bikeshedding, but there is at least the consideration of consistency with Python that you should probably check with the Nixpkgs architecture team (@infinisil since there is still now way to ping the team on GitHub).

No approval here because what matters is the code. Looks like a great contribution overall, thanks a lot!
