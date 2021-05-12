From: "Chocobozzz" <Chocobozzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Wed, 12 May 2021 09:32:36 +0000
Message-ID: <119110.c839621071@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-839621071
X-GitHub-Login: Chocobozzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Chocobozzz PeerTube uses IPC calls and any memory locks?

I don't think we do, but since we use nodejs and some modules and run processes like youtube-dl and ffmpeg I'm not 100% sure.
