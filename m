From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Fri, 16 Sep 2022 21:40:39 +0000
Message-ID: <165188.c1249847698@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1249847698
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the iGPU is supposed to drive both screens.  Reverse prime implies offloading and does more.  No it does not increase performance over offloading.  You can read more about reverse prime here. http://us.download.nvidia.com/XFree86/Linux-x86_64/515.65.01/README/primerenderoffload.html If possible, I'd prefer to keep discussion on what reverse prime is to a minimum since there are other resources available.

There's more to getting reverse prime working than those commands you listed.  Xorg config changes are required too.  If you are curious, I'd look at the changes in this PR and the NVIDIA docs I linked previously.
