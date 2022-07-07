From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireplumber: backport a fix for no sound in VMs
Date: Thu, 07 Jul 2022 18:31:35 +0000
Message-ID: <180560.c1178047976@nixpkgs.nixlore.dev>
In-Reply-To: <180560@nixpkgs.nixlore.dev>
References: <180560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180560#issuecomment-1178047976
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It not being used is the point, it crashes here: https://gitlab.freedesktop.org/pipewire/wireplumber/-/blob/c16e637c329bc9dda8544b18f5bd47a8d63ee253/src/scripts/monitors/alsa.lua#L169 otherwise
