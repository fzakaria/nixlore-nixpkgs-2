From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some JUCE packages on Darwin
Date: Thu, 11 May 2023 12:08:53 +0000
Message-ID: <230730.c1543881106@nixpkgs.nixlore.dev>
In-Reply-To: <230730@nixpkgs.nixlore.dev>
References: <230730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230730#issuecomment-1543881106
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin CI said `bespokesynth` also needs `Accelerate`, so added that:
```
/tmp/nix-build-bespokesynth-1.1.0.drv-0/source/libs/JUCE/modules/juce_audio_basics/juce_audio_basics.cpp:47:11: fatal error: 'Accelerate/Accelerate.h' file not found
```
