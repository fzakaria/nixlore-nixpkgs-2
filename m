From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm device name cleanup
Date: Sat, 04 Jul 2020 02:41:05 +0000
Message-ID: <92205.c653711091@nixpkgs.nixlore.dev>
In-Reply-To: <92205@nixpkgs.nixlore.dev>
References: <92205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92205#issuecomment-653711091
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After seeing another `driveDeviceName` usage example in #92122 in which 0-based indices were potentially confusing, I have changed `driveDeviceName` to use 1-based indices instead.  Thanks, @nh2!
