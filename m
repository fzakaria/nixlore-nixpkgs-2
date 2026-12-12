From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 341 -> 342
Date: Sat, 12 Dec 2026 19:38:51 +0000
Message-ID: <601234.c7658498672@nixpkgs.nixlore.dev>
In-Reply-To: <601234@nixpkgs.nixlore.dev>
References: <601234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601234#issuecomment-7658498672
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 28d9f73373cb58062f7b43e2b212910b3589568b → f5afdcd0082a7be35d5b7721e91ba88658eb3f81
```sh
npb -s x86_64-linux -s aarch64-linux --base 28d9f73373cb58062f7b43e2b212910b3589568b --head 5018e0f8bedf88b285311f1c471d7ddce3d5c9b4 --patch 5018e0f8bedf88b285311f1c471d7ddce3d5c9b4...f5afdcd0082a7be35d5b7721e91ba88658eb3f81
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 35 packages
- `diffoscopeMinimal`
- `diffoscope`
- `tests.dotnet.final-attrs.check-output`
- `tests.dotnet.final-attrs.output-matches-const`
- `tests.dotnet.final-attrs.override-has-no-effect`
- `tests.dotnet.final-attrs.override-modifies-output`
- `tests.dotnet.structured-attrs.check-output`
- `tests.dotnet.use-dotnet-from-env.fallback`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-path-env`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-root-env`
- `tests.replaceVars.replaceVars.succeeds-with-exemption`
- `tests.replaceVars.replaceVars.succeeds`
- `tests.replaceVars.replaceVarsWith.succeeds-with-exemption`
- `tests.replaceVars.replaceVarsWith.succeeds`
- `tests.substitute.legacySingleArg`
- `tests.substitute.legacySingleReplace`
- `tests.substitute.legacyString`
- `tests.substitute.legacyVar`
- `tests.substitute.substitutions`
- `tests.testers.testEqualContents.emptyFileAndDir`
- `tests.testers.testEqualContents.equalDir`
- `tests.testers.testEqualContents.equalExe`
- `tests.testers.testEqualContents.fileDiff`
- `tests.testers.testEqualContents.fileMissing`
- `tests.testers.testEqualContents.nonExistentPath`
- `tests.testers.testEqualContents.unequalExeInDir`
- `tests.testers.testEqualContents.unequalExe`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs`
- `tests.trivial-builders.symlinkJoin.symlinkJoin`
- `tests.writers.data.json`
- `tests.writers.data.toml`
- `tests.writers.data.yaml`

### `aarch64-linux`

✅ → ✅ · 35 packages
- `diffoscopeMinimal`
- `diffoscope`
- `tests.dotnet.final-attrs.check-output`
- `tests.dotnet.final-attrs.output-matches-const`
- `tests.dotnet.final-attrs.override-has-no-effect`
- `tests.dotnet.final-attrs.override-modifies-output`
- `tests.dotnet.structured-attrs.check-output`
- `tests.dotnet.use-dotnet-from-env.fallback`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-path-env`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-root-env`
- `tests.replaceVars.replaceVars.succeeds-with-exemption`
- `tests.replaceVars.replaceVars.succeeds`
- `tests.replaceVars.replaceVarsWith.succeeds-with-exemption`
- `tests.replaceVars.replaceVarsWith.succeeds`
- `tests.substitute.legacySingleArg`
- `tests.substitute.legacySingleReplace`
- `tests.substitute.legacyString`
- `tests.substitute.legacyVar`
- `tests.substitute.substitutions`
- `tests.testers.testEqualContents.emptyFileAndDir`
- `tests.testers.testEqualContents.equalDir`
- `tests.testers.testEqualContents.equalExe`
- `tests.testers.testEqualContents.fileDiff`
- `tests.testers.testEqualContents.fileMissing`
- `tests.testers.testEqualContents.nonExistentPath`
- `tests.testers.testEqualContents.unequalExeInDir`
- `tests.testers.testEqualContents.unequalExe`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs`
- `tests.trivial-builders.symlinkJoin.symlinkJoin`
- `tests.writers.data.json`
- `tests.writers.data.toml`
- `tests.writers.data.yaml`
