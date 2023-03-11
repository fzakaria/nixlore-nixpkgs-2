From: "Costabo1" <Costabo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libliftoff Project version: 0.5.0-dev
Date: Sat, 11 Mar 2023 22:04:57 +0000
Message-ID: <219571.c1465034003@nixpkgs.nixlore.dev>
In-Reply-To: <219571@nixpkgs.nixlore.dev>
References: <219571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219571#issuecomment-1465034003
X-GitHub-Login: Costabo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy 
Still having trouble to start up the Hyprland on my pi4. I tried install seatd package and run sudo seatd in the tty terminal. After that I got another error, seem missing some sort of drivers for my set up?

Here is my log

https://github.com/Costabo1/Nixos/blob/main/aarch64_error_log

and when I try start sway, I got these errors:

costabo1@Nixos ~ $ sway Thu Mar 9 20:04:48 2023
00:00:10.024 [wlr] [backend/backend.c:217] Found 0 GPUs, cannot create backend
00:00:10.025 [wlr] [backend/backend.c:390] Failed to open any DRM device
00:00:10.039 [sway/server.c:73] Unable to create backend
