From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imgui: Code using Imgui fails to compile when using platform backend imports
Date: Wed, 12 Apr 2023 14:59:53 +0000
Message-ID: <225791.c1505430045@nixpkgs.nixlore.dev>
In-Reply-To: <225791@nixpkgs.nixlore.dev>
References: <225791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225791#issuecomment-1505430045
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, not sure if that might help, but generally I set the `IMGUI_DIR` to `"${imgui}/include/imgui"` when using the nix shell. This has been the approach with some of these packages I mentioned on the previous comment.
