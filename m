From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nativeBuildInputs do not work
Date: Thu, 08 Sep 2022 16:39:43 +0000
Message-ID: <190289.c1240958712@nixpkgs.nixlore.dev>
In-Reply-To: <190289@nixpkgs.nixlore.dev>
References: <190289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190289#issuecomment-1240958712
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's true, but not all parts in nixos uses `callPackage` and I did not expect this behavior.
I created a PR to fix this issue.
