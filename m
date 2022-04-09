From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-libgpiod: add python3 to nativeBuildInputs; add to PYTHONPATH; resolves #166049
Date: Sat, 09 Apr 2022 13:22:14 +0000
Message-ID: <167867.c1094017903@nixpkgs.nixlore.dev>
In-Reply-To: <167867@nixpkgs.nixlore.dev>
References: <167867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167867#issuecomment-1094017903
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with the import was, that the PYTHONPATH wasn't modified. import works now.
