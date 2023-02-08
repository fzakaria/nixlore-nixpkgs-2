From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.soundfile: fix build on x86_64-darwin
Date: Wed, 08 Feb 2023 06:14:45 +0000
Message-ID: <215262.c1422072453@nixpkgs.nixlore.dev>
In-Reply-To: <215262@nixpkgs.nixlore.dev>
References: <215262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215262#issuecomment-1422072453
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215262` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python310Packages.elegy

  3 packages failed to build:

- python310Packages.pytorch-lightning
- python310Packages.tensorboardx
- python310Packages.trainer

  6 packages built:

- pianotrans
- python310Packages.librosa
- python310Packages.piano-transcription-inference
- python310Packages.soundfile (python310Packages.pysoundfile)
- python310Packages.torchlibrosa
- python311Packages.soundfile (python311Packages.pysoundfile)
