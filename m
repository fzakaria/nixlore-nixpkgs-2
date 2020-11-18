From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: removing terraform dependency
Date: Wed, 18 Nov 2020 17:49:49 +0000
Message-ID: <103670.c729847720@nixpkgs.nixlore.dev>
In-Reply-To: <103670@nixpkgs.nixlore.dev>
References: <103670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103670#issuecomment-729847720
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac thanks for your input. i've changed target branch to `staging-next`.

ideally what we would need: to have terraform packaged (whatever version along side terragrunt), as terragrunt obviously useless without terraform, but me being still novice in nixos pushed this change to at least make things simpler, before making them more complex.

and we would probably need to control providers download _only_ in a terraform wrapper.
