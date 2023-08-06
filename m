From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris: Unable to find the shared mono path
Date: Sun, 06 Aug 2023 22:13:28 +0000
Message-ID: <247586.c1666979780@nixpkgs.nixlore.dev>
In-Reply-To: <247586@nixpkgs.nixlore.dev>
References: <247586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247586#issuecomment-1666979780
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, Lutris manages its own wine builds (unless you specifically ask to use the system wine), so my question didn't really make sense. 

It warns you when your system doesn't have wine installed, because installing wine with the system's package manager will make sure the right dependencies are present. But this isn't how you do things with Nix.

I guess this is more of a Lutris issue (why doesn't it automatically provide wine-mono?).
