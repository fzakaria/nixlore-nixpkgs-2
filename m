From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber: Failed to open media device at /dev/media0: No such file or directory
Date: Wed, 03 May 2023 19:03:30 +0000
Message-ID: <229727.c1533552759@nixpkgs.nixlore.dev>
In-Reply-To: <229727@nixpkgs.nixlore.dev>
References: <229727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229727#issuecomment-1533552759
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like https://gitlab.freedesktop.org/pipewire/wireplumber/-/issues/443, which is likely actually caused by your webcam not initializing correctly. Do you have any errors in `dmesg`?
