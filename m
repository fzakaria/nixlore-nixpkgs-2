From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyzer's wrapper shouldn't set `RUST_SRC_PATH`
Date: Tue, 31 Dec 2024 07:24:07 +0000
Message-ID: <212439.c2566199639@nixpkgs.nixlore.dev>
In-Reply-To: <212439@nixpkgs.nixlore.dev>
References: <212439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212439#issuecomment-2566199639
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfly and I are not sure what the benefit of setting this variable in the wrapper is, but in our use case, it was only a hindrance for the reason mentioned above that stable cargo errors on it. Our workaround is to use `pkgs.rust-analyzer-unwrapped` instead.
