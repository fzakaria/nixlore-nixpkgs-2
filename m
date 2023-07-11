From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foundationdb java client native library missing
Date: Tue, 11 Jul 2023 08:58:36 +0000
Message-ID: <242576.c1630432919@nixpkgs.nixlore.dev>
In-Reply-To: <242576@nixpkgs.nixlore.dev>
References: <242576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242576#issuecomment-1630432919
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you could create a `shell.nix` like [this](https://ryantm.github.io/nixpkgs/builders/special/mkshell/) and do the export in `shellHook`?
