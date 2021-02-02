From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid symlinking to /bin when building singularity containers (or warn on clashes)
Date: Tue, 02 Feb 2021 14:25:01 +0000
Message-ID: <93122.c771670069@nixpkgs.nixlore.dev>
In-Reply-To: <93122@nixpkgs.nixlore.dev>
References: <93122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93122#issuecomment-771670069
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ShamrockLee which bit, the warning on masking or using path instead of symlinking?

Using PATH.
I'm working on a singularity version of [LnL7/nix-docker](https://github.com/LnL7/nix-docker)
I'm trying to make it accept environment variables (including PATH) by adding `.singularity.d/env/90-environment.sh`. It still doesn't seem to work.
PATH is nessesary for --fakeroot to work.
