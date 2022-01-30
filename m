From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pulseaudio: remove broken support for 32bit on 64bit systems
Date: Sun, 30 Jan 2022 21:14:44 +0000
Message-ID: <157352.r867205377@nixpkgs.nixlore.dev>
In-Reply-To: <157352@nixpkgs.nixlore.dev>
References: <157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157352#pullrequestreview-867205377
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The alsa 32bit options have been pretty widely recommended in the past due to steam so I'd like to see a proper deprecation error instead of just silently removing the options.

The pipewire portion of the diff looks good to me otherwise.
