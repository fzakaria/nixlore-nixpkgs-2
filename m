From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 22:28:15 +0000
Message-ID: <221075.c1467060593@nixpkgs.nixlore.dev>
In-Reply-To: <221075@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#issuecomment-1467060593
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, the scope of this module could be expanded to provide an out-of-the-box working configuration for "compositor + greeter + daemon", but I believe it would be difficult to make the configuration options properly generic over all possible desired combinations. This may not be a concern however, as the NixOS contributor guide says to only provide the most common desired options for the most minimal configuration possible. Then that leads us back to just not addressing the issue in the first place.
