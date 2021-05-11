From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: added sound.hdaJackRetask option
Date: Tue, 11 May 2021 20:51:53 +0000
Message-ID: <122497.c839157024@nixpkgs.nixlore.dev>
In-Reply-To: <122497@nixpkgs.nixlore.dev>
References: <122497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122497#issuecomment-839157024
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about using `hardware.firmware` or adding a `udev` rule to echo necessary kernel module parameter right after device creation?
