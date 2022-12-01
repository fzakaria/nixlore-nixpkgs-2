From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: let nautilus show audio/video properties
Date: Thu, 01 Dec 2022 13:19:16 +0000
Message-ID: <198617.c1333760627@nixpkgs.nixlore.dev>
In-Reply-To: <198617@nixpkgs.nixlore.dev>
References: <198617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198617#issuecomment-1333760627
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why yet, but this patch seems to cause pulseaudio to fail creating a gstreamer `capsfilter` in nixos 22.11: https://github.com/NixOS/nixpkgs/issues/203919
