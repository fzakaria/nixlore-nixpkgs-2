From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate waf issues
Date: Sat, 02 Sep 2023 17:31:54 +0000
Message-ID: <248425.c1703895812@nixpkgs.nixlore.dev>
In-Reply-To: <248425@nixpkgs.nixlore.dev>
References: <248425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248425#issuecomment-1703895812
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that `fomp` has `python3` in `buildInputs` instead of `nativeBuildInputs`.
