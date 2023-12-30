From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: Save state before sleep
Date: Sat, 30 Dec 2023 14:38:56 +0000
Message-ID: <223072.c1872539782@nixpkgs.nixlore.dev>
In-Reply-To: <223072@nixpkgs.nixlore.dev>
References: <223072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223072#issuecomment-1872539782
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the issue was caused by conflicts between ALSA and PipeWire. After removing `sound.enable` from my configuration everything works now.
