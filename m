From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Thu, 03 Oct 2024 13:44:35 +0000
Message-ID: <217119.c2391465034@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-2391465034
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand why this issue should be closed. This is an issue about the way we package some applications in Nixpkgs and while the root cause is kernel behaviour it is still a bug in NixOS. No other distribution is affected by this issue, unless you treat Flatpak as its own distribution, of course.

There is a possibility of this being fixed in the future, so I think this issue should be kept open.
