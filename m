From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rarely, my system can't run any new graphical application and gives me errors like "Cannot open display"
Date: Tue, 02 Feb 2021 10:08:09 +0000
Message-ID: <110494.c771523579@nixpkgs.nixlore.dev>
In-Reply-To: <110494@nixpkgs.nixlore.dev>
References: <110494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110494#issuecomment-771523579
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, I've no idea. The strange thing to me is that it "disconnects" suddently all opened programs, while new programs are "connected" properly. I guess it's not possible to change the environment of all programs at the same time… Could it be possible that some X11 related libraries keep an internal state for each program, in such a way that if this library/binary is restarted it loses all the state of other libraries? One question would then be: why is this library restarded sometimes, and whx is it so hard to reproduce?
