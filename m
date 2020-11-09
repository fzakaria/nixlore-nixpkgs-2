From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Mon, 09 Nov 2020 19:41:56 +0000
Message-ID: <103225.c724235440@nixpkgs.nixlore.dev>
In-Reply-To: <103225@nixpkgs.nixlore.dev>
References: <103225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225#issuecomment-724235440
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `audio_client` was removed you might want to add an assert for the package to be `pulseaudio-hsphfpd`. I don't think it affects anything if you use the normal pulseaudio package with hsphfpd activated but HFP probably won't work (I believe? I don't remember exactly).
