From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.tensorflow-bin` build failure on x86_64-linux as of `e29253ad`
Date: Mon, 11 Apr 2022 21:26:55 +0000
Message-ID: <167442.c1095583024@nixpkgs.nixlore.dev>
In-Reply-To: <167442@nixpkgs.nixlore.dev>
References: <167442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167442#issuecomment-1095583024
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best course of action to fix this is to upgrade tensorflow-bin to 2.8.0 (currently 2.7). However, there are no macOS wheels for 2.8.0 as far as I can tell (https://github.com/tensorflow/tensorflow/issues/55581).
