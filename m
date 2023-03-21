From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa_23: init at 23.0.1
Date: Tue, 21 Mar 2023 17:50:27 +0000
Message-ID: <217883.c1478341865@nixpkgs.nixlore.dev>
In-Reply-To: <217883@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883#issuecomment-1478341865
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know there are options `hardware.opengl.package` (and `.package32`) but they're marked as internal and I'm not sure if switching this way really works without issues.

Just as a data point, I've been able to use this "internal" option just fine for just over 2 months now: https://github.com/cole-h/nixos-config/blob/3d8ba5971794df6422353c5236e7c06bb36428de/hosts/scadrial/modules/rtx4090-compat.nix#L29-L38. It just doesn't appear in `man configuration.nix`.
