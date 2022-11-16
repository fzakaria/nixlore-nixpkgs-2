From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start chromium without `--use-gl=desktop` on raspberry pi 3 (aarch64): `ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer. `
Date: Wed, 16 Nov 2022 08:24:23 +0000
Message-ID: <200497.c1316582877@nixpkgs.nixlore.dev>
In-Reply-To: <200497@nixpkgs.nixlore.dev>
References: <200497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200497#issuecomment-1316582877
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the env var is `LIBGL_ALWAYS_SOFTWARE=1`. Try that.
