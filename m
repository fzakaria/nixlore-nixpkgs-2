From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: init at 0.0.1
Date: Tue, 04 Jan 2022 22:34:50 +0000
Message-ID: <153496.c1005221743@nixpkgs.nixlore.dev>
In-Reply-To: <153496@nixpkgs.nixlore.dev>
References: <153496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153496#issuecomment-1005221743
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada review comments adopted in latest commit. thanks again!

@legendofmiracles updated test now actually tests for a working install -- similar to [macvim's path issues](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/editors/vim/macvim.nix#L23), `osascript` needed to be symlinked into `$out` for the test to pass, since it wasn't being found otherwise (though it still works on darwin for the end user). also moved it back to `installCheckPhase` per @thiagokokada's second review to avoid the circular dependency, but now it actually tests correctly.
