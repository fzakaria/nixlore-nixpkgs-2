From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Easyeffects crashes when Echo Canceller is used
Date: Thu, 15 Sep 2022 18:03:20 +0000
Message-ID: <189481.c1248430523@nixpkgs.nixlore.dev>
In-Reply-To: <189481@nixpkgs.nixlore.dev>
References: <189481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189481#issuecomment-1248430523
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, it seems to be something wrong with speex when configured to use the fftw library... not sure what, but this doesn't crash:
`easyeffects.override { speexdsp = speexdsp.overrideAttrs (old: { configureFlags = []; }); }`
