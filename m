From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 2.22.1 -> 2.22.2
Date: Mon, 23 Nov 2020 01:43:23 +0000
Message-ID: <104213.c731888537@nixpkgs.nixlore.dev>
In-Reply-To: <104213@nixpkgs.nixlore.dev>
References: <104213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104213#issuecomment-731888537
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. One of my machines ran into this problem when building from master and Hydra produces the error as well. Interestingly OfBorg reported a successful build on the last commit in this PR's source branch. Maybe the problem only occured after merging it with the latest master changes. Reverting the "prometheus: 2.22.1 -> 2.22.2" commit definitely fixes the build.
Oh and I should clarify: Not the NixOS tests are failing but the package's checkPhase.
