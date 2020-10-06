From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] firefox: enable pipewire+webrtc for wayland users
Date: Tue, 06 Oct 2020 07:20:37 +0000
Message-ID: <99692.c704082716@nixpkgs.nixlore.dev>
In-Reply-To: <99692@nixpkgs.nixlore.dev>
References: <99692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99692#issuecomment-704082716
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build firefox from nixpkgs master without wayland and it broke because it couldn't find `-lpipewire` so  something needs to be reported: either on the original PR or as a new issue. No point pretending that wayland is an option if it breaks when turned off.
