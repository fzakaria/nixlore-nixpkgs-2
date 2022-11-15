From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start chromium without `--use-gl=desktop` on raspberry pi 3 (aarch64): `ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer. `
Date: Tue, 15 Nov 2022 15:18:07 +0000
Message-ID: <200497.c1315459852@nixpkgs.nixlore.dev>
In-Reply-To: <200497@nixpkgs.nixlore.dev>
References: <200497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200497#issuecomment-1315459852
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks. But if the RPI's OpenGL driver is broken, isn't it surprising that `--use-gl=desktop` is working?

So I tried it in the aarch64 vm and I still get the same error (short read). I will try later today on the raspberry pi what it is doing.
