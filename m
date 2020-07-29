From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapserver: update module to work with snapcast 0.20
Date: Wed, 29 Jul 2020 14:20:16 +0000
Message-ID: <94071.c665693486@nixpkgs.nixlore.dev>
In-Reply-To: <94071@nixpkgs.nixlore.dev>
References: <94071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94071#issuecomment-665693486
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim I also believe we need to add a static group for snapcast, since we need to allow other users like `mpd` to write to the pipe at `/run/snapserver/mpd`.
