From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseeffects: 4.8.4 -> 5.0.0, pulseeffects-legacy: init at 4.8.4
Date: Tue, 09 Feb 2021 23:22:29 +0000
Message-ID: <112591.c776311764@nixpkgs.nixlore.dev>
In-Reply-To: <112591@nixpkgs.nixlore.dev>
References: <112591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112591#issuecomment-776311764
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this still need `gst-plugins-good` now that it switched from `pulsesrc` to `pipewiresrc`? Could you try to remove it, test pulseeffects and check the output in the terminal for any messages about missing GStreamer elements?
