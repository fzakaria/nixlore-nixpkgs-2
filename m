From: "ngotchac" <ngotchac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi failure for amdgpu
Date: Wed, 29 Mar 2023 16:11:29 +0000
Message-ID: <221535.c1488905565@nixpkgs.nixlore.dev>
In-Reply-To: <221535@nixpkgs.nixlore.dev>
References: <221535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221535#issuecomment-1488905565
X-GitHub-Login: ngotchac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the exact same experience: `vainfo` not working in `nix-shell`, but working when adding `libva-utils` to my system. However, it seems that `mpv` fails at hardware decoding a H264 video, and `vlc` doesn't complain, but renders garbage :/
