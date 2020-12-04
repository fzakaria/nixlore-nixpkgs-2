From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 16:55:34 +0000
Message-ID: <95226.c738893694@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738893694
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated my comment. I don't get the problem really.

Those errors basically mean that git-lfs doesn't work properly. I'm at a loss here too.

I will add a "override version" option so that we can also skip the version checks and directly use `fetchFromGitLab` and see if it works.
