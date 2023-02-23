From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Easyeffects crashes when Echo Canceller is used
Date: Thu, 23 Feb 2023 20:03:47 +0000
Message-ID: <189481.c1442362312@nixpkgs.nixlore.dev>
In-Reply-To: <189481@nixpkgs.nixlore.dev>
References: <189481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189481#issuecomment-1442362312
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, it seems to be something wrong with speex when configured to use the fftw library... not sure what, but this doesn't crash: `easyeffects.override { speexdsp = speexdsp.overrideAttrs (old: { configureFlags = []; }); }`

Unfortunately this didn't seem to do the trick for me, it still crashes with the Echo Canceller.
