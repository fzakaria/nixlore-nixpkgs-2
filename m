From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 01:20:50 +0000
Message-ID: <164712.c1075810729@nixpkgs.nixlore.dev>
In-Reply-To: <164712@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#issuecomment-1075810729
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following build error with `tts`:
```
error: builder for '/nix/store/8vxqcqan43nks5xy8m4rdx6846r0d4vd-tts-0.6.1.drv' failed with exit code 1;
       last 10 log lines:
       > The conflict is caused by:
       >     tts 0.6.1 depends on torch>=1.7
       >     coqui-trainer 0.0.5 depends on torch>=1.7
       >     torchaudio 0.11.0+cu113 depends on torch==1.11.0
       >
       > To fix this you could try to:
       > 1. loosen the range of package versions you've specified
       > 2. remove package versions to allow pip attempt to solve the dependency conflict
       >
       > ERROR: ResolutionImpossible: for help visit https://pip.pypa.io/en/latest/user_guide/#fixing-conflicting-dependencies
```
