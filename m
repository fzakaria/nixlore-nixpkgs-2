From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Fri, 10 Dec 2021 21:28:05 +0000
Message-ID: <149487.c991306543@nixpkgs.nixlore.dev>
In-Reply-To: <149487@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991306543
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-149487]$ $buildInputs/bin/Surge\ XT
Segmentation fault (core dumped)
```
```
[#0] Id 1, Name: "Surge XT", stopped 0x712ab5 in juce::ComponentBoundsConstrainer::setBoundsForComponent(juce::Component*, juce::Rectangle<int>, bool, bool, bool, bool) (), reason: SIGSEGV
─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── trace ────
[#0] 0x712ab5 → juce::ComponentBoundsConstrainer::setBoundsForComponent(juce::Component*, juce::Rectangle<int>, bool, bool, bool, bool)()
[#1] 0x75638c → juce::DocumentWindow::DocumentWindow(juce::String const&, juce::Colour, int, bool)()
[#2] 0x4af119 → juce::StandaloneFilterApp::createWindow()()
[#3] 0x4b0188 → juce::StandaloneFilterApp::initialise(juce::String const&)()
[#4] 0x5a599e → juce::JUCEApplicationBase::initialiseApp()()
[#5] 0x47264c → juce::JUCEApplicationBase::main()()
[#6] 0x7ffff78f0780 → __libc_start_main()
[#7] 0x4a46da → _start()
```
