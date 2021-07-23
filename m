From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 460.73.01 -> 470.57.02
Date: Fri, 23 Jul 2021 12:16:43 +0000
Message-ID: <130664.c885597669@nixpkgs.nixlore.dev>
In-Reply-To: <130664@nixpkgs.nixlore.dev>
References: <130664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130664#issuecomment-885597669
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does suspend/resume work with this? It seems some `nvidia-sleep.sh` script is missing from recent driver releases? They're needed when `hardware.nvidia.powerManagement.enable = true`
