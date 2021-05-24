From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Mon, 24 May 2021 13:10:57 +0000
Message-ID: <123972.c847032441@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-847032441
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a mistake while searching through the git log, the fix is not included in the channel at the moment :(.

It would have been included in the latest Hydra evaluation but the tested build job has failed, see: https://hydra.nixos.org/job/nixos/trunk-combined/tested .
The channel will only update when the tested build job succeeds on a future Hydra evaluation.

@mudrii As for the workaround, can you also add the overlay to [home-manager.nix#L6](https://github.com/mudrii/nixlenovodot/blob/db5ddb4ae88619c7d757645bbd1b9cbc67883b1e/home-manager.nix#L6) and any other `import <unstable>` that I might have missed.
