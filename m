From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrap mold inside script so dynamic linking works
Date: Fri, 20 Oct 2023 08:09:48 +0000
Message-ID: <242816.c1772278083@nixpkgs.nixlore.dev>
In-Reply-To: <242816@nixpkgs.nixlore.dev>
References: <242816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242816#issuecomment-1772278083
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this relevant anymore? In addition to `useMoldLinker`, we also have `mold-wrapped` now. Here's a test we have for it in `mold`:

https://github.com/NixOS/nixpkgs/blob/d5be94e462be6a6dc99c1a977e88020b0404bc3c/pkgs/development/tools/mold/default.nix#L97-L100
