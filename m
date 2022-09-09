From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-25
Date: Fri, 09 Sep 2022 09:13:29 +0000
Message-ID: <188284.c1241716842@nixpkgs.nixlore.dev>
In-Reply-To: <188284@nixpkgs.nixlore.dev>
References: <188284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188284#issuecomment-1241716842
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fox `x86_64-linux` the [regressions](https://hydra.nixos.org/eval/1779804?filter=x86_64-linux&compare=1779817) seem mainly due to openssl upgrade so far.*  Perhaps it's not significant, but I see *multiple* cases of cargo not dealing with openssl update, e.g. https://hydra.nixos.org/log/ds44h79zyjydl10n50308lgi3ffkdf11-quill-0.2.7.drv

\* Hydra is still processing slowly, as only one Linux builder works, added in an emergency fashion.  Darwin builders also seem significantly worse than usual, including x86 emulation issues.
