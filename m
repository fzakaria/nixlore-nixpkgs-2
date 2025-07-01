From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.nautilus: No thumbnails for heic/heif files
Date: Tue, 01 Jul 2025 07:28:25 +0000
Message-ID: <164021.c3022280549@nixpkgs.nixlore.dev>
In-Reply-To: <164021@nixpkgs.nixlore.dev>
References: <164021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164021#issuecomment-3022280549
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be possible to add it to Nautilus but it is not clear to me how common these file types are and if the increased closure size is worth it. We already had people complaining about our Nautilus package being bloated by GStreamer.

Not sure if you're still working on this @jtojnar but both iOS and Android shoot pictures in .heic, so they are incredibly, incredibly common. It would make sense to include it by default and give people an opt-out if they really want to shrink their Nautilus by a few mb.
