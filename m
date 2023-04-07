From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chipsec
Date: Fri, 07 Apr 2023 17:16:41 +0000
Message-ID: <225016.c1500477915@nixpkgs.nixlore.dev>
In-Reply-To: <225016@nixpkgs.nixlore.dev>
References: <225016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225016#issuecomment-1500477915
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chipsec doesn't include `kernel.moduleBuildDependencies` in `nativeBuildInputs`, that's why it fails
