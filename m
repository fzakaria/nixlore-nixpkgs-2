From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-libgpiod: add python3 to nativeBuildInputs; add to PYTHONPATH; resolves #166049
Date: Mon, 11 Apr 2022 15:26:01 +0000
Message-ID: <167867.c1095195326@nixpkgs.nixlore.dev>
In-Reply-To: <167867@nixpkgs.nixlore.dev>
References: <167867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167867#issuecomment-1095195326
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 So would it be preferred to add the stuff (that's missing for successful cross compilation) to the normal libgpiod package with behind `lib.optionals withPython`?
I don't know yet what's best practice in this regard.
