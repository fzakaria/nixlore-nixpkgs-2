From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: error out if enabled component test does not exist
Date: Wed, 07 Apr 2021 14:22:58 +0000
Message-ID: <118703.r630073886@nixpkgs.nixlore.dev>
In-Reply-To: <118703@nixpkgs.nixlore.dev>
References: <118703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118703#pullrequestreview-630073886
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM
* [x] Commits LGTM
* [ ] Doesn't build via ``nix-review`` currently (x86-64-linux):

```
Finished executing pythonRemoveTestsDir
  running install tests
  no Makefile or custom installCheckPhase, doing nothing
  pythonCatchConflictsPhase
  pythonRemoveBinBytecodePhase
  pythonImportsCheckPhase
  Executing pythonImportsCheckPhase
  pytestCheckPhase
  Executing pytestCheckPhase
  ERROR: Tests for component 'accuweather' were enabled, but they do not exist!```
