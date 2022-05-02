From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup is broken when used with tpm2
Date: Mon, 02 May 2022 08:29:51 +0000
Message-ID: <167994.c1114618055@nixpkgs.nixlore.dev>
In-Reply-To: <167994@nixpkgs.nixlore.dev>
References: <167994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1114618055
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ `LD_LIBRARY_PATH` and `DT_R(UN)PATH` are different things - the [above proposal](https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1104396515) would rely on `RUNPATH`, rather than setting `LD_LIBRARY_PATH` - which is what we want here, and I'm happy to test a PR with it :slightly_smiling_face:  Could you open one? :wink:
