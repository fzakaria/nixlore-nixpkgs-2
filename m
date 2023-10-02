From: "shadyalfred" <shadyalfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bumblebee
Date: Mon, 02 Oct 2023 13:57:25 +0000
Message-ID: <258495.c1743067881@nixpkgs.nixlore.dev>
In-Reply-To: <258495@nixpkgs.nixlore.dev>
References: <258495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258495#issuecomment-1743067881
X-GitHub-Login: shadyalfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved
https://github.com/NixOS/nixpkgs/issues/30185#issuecomment-505789872
+  `services.xserver.videoDrivers = ["intel"];`
