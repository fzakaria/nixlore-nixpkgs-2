From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Sun, 16 Apr 2023 16:36:32 +0000
Message-ID: <226346.c1510427495@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1510427495
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ybnesm No worries about the stability, I'm just glad that you took the time to even create this service at all :) Based on what you've shared here, I assume something like `sudo systemctl restart keyd.service` would serve as a temporary workaround then (i.e. in an i3 or zsh startup configuration)?

No, if you plug in the keyboard before turning on the laptop, it should work fine (in my case it works). But if you turn on the laptop and then plug in the keyboard  you may restart the service as a workaround.
