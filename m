From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Sun, 20 Aug 2023 02:58:47 +0000
Message-ID: <218394.c1685162026@nixpkgs.nixlore.dev>
In-Reply-To: <218394@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#issuecomment-1685162026
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright @dit7ya it is fully solved now. Build deps are conditionally added, and there is an assert to make sure that people only enter a valid backend.
