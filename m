From: "ctittel" <ctittel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Fri, 30 Sep 2022 14:03:03 +0000
Message-ID: <188719.c1263618399@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1263618399
X-GitHub-Login: ctittel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in this as well, but have never packaged something for NixOS.
Maybe one approach could be to wrap the official .deb from Google and patch it with patchelf?
Here are the official installation instructions: [https://coral.ai/docs/accelerator/get-started](https://coral.ai/docs/accelerator/get-started/#runtime-on-linux)
