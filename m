From: "TheRedHerring95" <TheRedHerring95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Sun, 27 Apr 2025 08:30:18 +0000
Message-ID: <244934.c2833323204@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-2833323204
X-GitHub-Login: TheRedHerring95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yeah, that'd do it. 

Okay, now it's building, but it looks like the application's not there after it's done. I know it's doing _something_, because it's got this line 
`building '/nix/store/vrsfgz95g2mvzy2qdhnk9dpmxxsjzp6x-handbrake.drv'...`
but it's not showing up in the applications list. Does it go through as a different type of application that I have to run a different way or add there manually? Or do I still need to keep the normal handbrake entry and that's just used while building it?  I assumed that would be the `lib.getExe pkgs.handbrake` part, but maybe that was a misunderstanding?
