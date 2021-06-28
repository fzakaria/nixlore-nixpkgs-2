From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop takes 30s to show the main window with pipewire
Date: Mon, 28 Jun 2021 15:25:02 +0000
Message-ID: <128514.c869779479@nixpkgs.nixlore.dev>
In-Reply-To: <128514@nixpkgs.nixlore.dev>
References: <128514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128514#issuecomment-869779479
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configuration snippet you posted ENABLES pulseaudio emulation in pipewire. There was indeed an issue like this in the pulse emulation but it was fixed over half a year ago. FWIW telegram-desktop opens its window in ~2s here.
