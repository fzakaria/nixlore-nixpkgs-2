From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: add rtc_use_pipewire
Date: Sun, 07 Jun 2020 08:49:47 +0000
Message-ID: <89565.c640179242@nixpkgs.nixlore.dev>
In-Reply-To: <89565@nixpkgs.nixlore.dev>
References: <89565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89565#issuecomment-640179242
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli without 1535270 the webrtc pipewire flag does not appear. It seems that pipewire needs to be in the chromium library path for this flag to be made available (it's the same on Arch - without libpipewire02 on the global lib path, it won't work - see https://www.archlinux.org/packages/extra/x86_64/chromium/).
