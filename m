From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitMinimal: build without gettext
Date: Tue, 08 Dec 2026 16:41:29 +0000
Message-ID: <598661.c7523873479@nixpkgs.nixlore.dev>
In-Reply-To: <598661@nixpkgs.nixlore.dev>
References: <598661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598661#issuecomment-7523873479
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208164129.v0WwVTuRDivfB7TE3C1HLNClO6aVJtAM65lhW7KsMcQ@z>

Results for building `gitMinimal` and its test suite (in particular including all the fetchgit tests and the buildbot NixOS test). Commits are a bit awkward as I cherry-picked things onto nixpkgs-unstable to reduce how much of the world I needed to rebuild.

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 9166c1c574e359658c018c4a8a852ded7e553a18 → a271001673612d0ee9e5d9b336a6f3401fc77acf
```sh
npb -p gitMinimal -s x86_64-linux --base 9166c1c574e359658c018c4a8a852ded7e553a18 --head a271001673612d0ee9e5d9b336a6f3401fc77acf
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 21 packages
- `gitMinimal.tests.buildbot-integration`
- `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `gitMinimal.tests.collect-rev`
- `gitMinimal.tests.describe-tag-from-rev`
- `gitMinimal.tests.describe-tag`
- `gitMinimal.tests.dumb-http-signed-tag`
- `gitMinimal.tests.fetchTags`
- `gitMinimal.tests.leave-git`
- `gitMinimal.tests.prefetch-git-no-add-path`
- `gitMinimal.tests.rootDir`
- `gitMinimal.tests.simple-tag`
- `gitMinimal.tests.simple`
- `gitMinimal.tests.sparseCheckoutNonConeMode`
- `gitMinimal.tests.sparseCheckout`
- `gitMinimal.tests.submodule-deep`
- `gitMinimal.tests.submodule-leave-git-deep`
- `gitMinimal.tests.submodule-leave-git`
- `gitMinimal.tests.submodule-revision-count`
- `gitMinimal.tests.submodule-simple`
- `gitMinimal.tests.withGitConfig`
- `gitMinimal`
