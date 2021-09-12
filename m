From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop crashes on native wayland
Date: Sun, 12 Sep 2021 14:38:40 +0000
Message-ID: <137530.c917649044@nixpkgs.nixlore.dev>
In-Reply-To: <137530@nixpkgs.nixlore.dev>
References: <137530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137530#issuecomment-917649044
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that both have the same cause (`enable-features` being discarded, so Wayland mode is started without `UseOzonePlatform`), so I'm going to close this and leave the other one open until we have a fix (which I expect tomorrow since there's a new patch-level release scheduled anyways).
