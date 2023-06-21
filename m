From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Audacity` playback cursor doesn't get updated when running under Wayland
Date: Wed, 21 Jun 2023 09:00:56 +0000
Message-ID: <238910.c1600463239@nixpkgs.nixlore.dev>
In-Reply-To: <238910@nixpkgs.nixlore.dev>
References: <238910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238910#issuecomment-1600463239
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True. The `GDK_BACKEND=x11` workaround might not be generally applicable, for example, it would break Audacity on a pure Wayland configuration (i.e. with XWayland disabled).
