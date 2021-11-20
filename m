From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Sat, 20 Nov 2021 16:07:25 +0000
Message-ID: <144708.c974672040@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#issuecomment-974672040
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go! I guess this is good to merge (of course feel free to do a bit of testing, I don't have much time to test it way beyond "it compiles and run" this time... but 1.1 is quite close to 1.0.999 I guess)

Btw, sorry, I did a bit of mess-up with the last commits (I added utillinux to remove a line "mount.pc not found, required by gio", but utillinux is present on my system but not on master… but anyway I don't think it's required as when I add utilinux it also asks other strange dependencies, like selinux… In case anyone knows a potential application of these utilities, please let me know I can add them). When you merge, can you make sure to squash them? ;-)
