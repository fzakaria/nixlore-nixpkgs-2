From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Thu, 03 Feb 2022 04:57:53 +0000
Message-ID: <157907.c1028603861@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#issuecomment-1028603861
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using this branch, I was able to get dota to launch with the soldier-on-scout runtime but it doesn't seem to remember my video settings nor can I save video settings. Thus the game always launches in windowed mode using opengl rather than vulkan. Forcing vulkan by using `-vulkan` launch flag fails as the game reverts back to opengl.
> 
> [The command-line output from steam complains about missing libcairo, libtensorflow, failed dbus connection, etc.](https://github.com/NixOS/nixpkgs/files/7991839/log.txt)
> 
> As for Proton, I launched Quake Champions with Proton Experimental but it was extremely slow. CLI output indicated it was using lavapipe: `WARNING: lavapipe is not a conformant vulkan implementation, testing use only.`

Do you use nvidia or AMD for a gpu?
