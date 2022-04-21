From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 19:54:48 +0000
Message-ID: <169618.c1105694450@nixpkgs.nixlore.dev>
In-Reply-To: <169618@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#issuecomment-1105694450
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Thanks for the review. I am not so experienced with Nix, I hope I did apply your comments correct :)

I have removed the `autoPatchelfHook` as it always throw a warning with `patchelf: cannot find section '.dynamic'. The input file is most likely statically linked`

The binary also works without it on my NixOS Server. 

FYI: After this PR I would proceed on the Probe :)
