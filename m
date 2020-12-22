From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: documentation.info.enable broken
Date: Tue, 22 Dec 2020 05:23:13 +0000
Message-ID: <107216.c749345579@nixpkgs.nixlore.dev>
In-Reply-To: <107216@nixpkgs.nixlore.dev>
References: <107216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107216#issuecomment-749345579
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will note, I even thought I somehow killed my machine because this error was soo confusing that maybe my `nix store` was just done. (a good chance to repartition with a better filesystem anyways). That made no change and then I realized "wtf" and tracked it back to this. What lead me to think it was just my machine blowing up was, it seemed to happen suddenly. I'm now wondering if I can bisect my configuration to see if a change in one of the flakes caused it. (that being nixpkgs).
