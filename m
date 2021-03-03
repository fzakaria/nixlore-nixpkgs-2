From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_11: build from git
Date: Wed, 03 Mar 2021 05:39:40 +0000
Message-ID: <114828.c789448344@nixpkgs.nixlore.dev>
In-Reply-To: <114828@nixpkgs.nixlore.dev>
References: <114828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114828#issuecomment-789448344
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In upstream (and in some Linux distros) there are already LLVM 12 (`12.0.0-rc2` tag) and LLVM 13 (`master` branch).

NixOS does not have to provide them out-of-the-box.

Just switching to them by `.override{src=}` would be very nixy.
