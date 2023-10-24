From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: add enableRealtime option
Date: Tue, 24 Oct 2023 18:27:25 +0000
Message-ID: <259066.c1777797831@nixpkgs.nixlore.dev>
In-Reply-To: <259066@nixpkgs.nixlore.dev>
References: <259066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259066#issuecomment-1777797831
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada can you please revert this PR? Or at least disable it by default. It doesn't work correctly and breaks pipewire-jack, as it relies on LD_LIBRARY_PATH and with this it is unset, previous PR also broke steam, but now it works for some reason, perhaps something was changed in the bubblewrap usage.
> 

Feel free to open a PR to disable it by default.
