From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.tensorflow-bin` build failure on x86_64-linux as of `6140c314`
Date: Sun, 17 Apr 2022 06:21:30 +0000
Message-ID: <169014.c1100813549@nixpkgs.nixlore.dev>
In-Reply-To: <169014@nixpkgs.nixlore.dev>
References: <169014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169014#issuecomment-1100813549
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is just the same tensorflow-bin issue as before. 

I updated nixpkgs-upkeep to try to report on the actual package that is broken, and not on things in its reverse transitive dependency closure that are broken as a result. Unfortunately bc the nix store paths for tensorflow and tensorflow-bin look the same (have the same pname) it gives a slightly weird result in this case... I'll have to think if there's something that can be done to clean this up...
