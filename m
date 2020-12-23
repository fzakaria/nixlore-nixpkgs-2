From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: install gstreamer plugins
Date: Wed, 23 Dec 2020 20:40:36 +0000
Message-ID: <107489.c750465416@nixpkgs.nixlore.dev>
In-Reply-To: <107489@nixpkgs.nixlore.dev>
References: <107489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107489#issuecomment-750465416
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if gstreamer applications (like totem) can automatically use the pipewire plugins when available.  If this is the case, then we should probably make an `GST_PLUGINS_SYSTEM_PATH_1_0` environment variable instead.
