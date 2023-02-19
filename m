From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Add Developing the Test Driver
Date: Sun, 19 Feb 2023 00:38:42 +0000
Message-ID: <216660.rc1111129976@nixpkgs.nixlore.dev>
In-Reply-To: <216660.rc1109002670@nixpkgs.nixlore.dev>
References: <216660@nixpkgs.nixlore.dev> <216660.rc1109002670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216660#discussion_r1111129976
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/developing-the-test-driver.chapter.md b/nixos/doc/manual/development/developing-the-test-driver.chapter.md
> @@ -0,0 +1,43 @@
> [...]
> +4. Push the PR to `python-test-refactoring` and evaluate the PR on Hydra
> +5. Create a comparison URL by navigating to the latest build of the PR and adding to the URL `?compare=<previous>`. This is not necessary for the evaluation that comes right after the baseline.
> +
> +Review the removed tests and newly failed tests using the constructed URL; otherwise you will accidentally compare iterations of the PR instead of changes to the PR base.
> +
> +As we currently have some flaky tests, newly failing tests are expected, but should be reviewed to make sure that
> + - The number of failures did not increase significantly.
> + - All failures that do occur can reasonably be assumed to fail for a different reason than the changes.

Indeed I think it'd be very interesting to deep a little further into Hermit, see what improvements in test reproducibility we can get and at what cost. I'll certainly work on that subject soon, available to chat more about it.
