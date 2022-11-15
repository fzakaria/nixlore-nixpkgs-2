From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start chromium without `--use-gl=desktop` on raspberry pi 3 (aarch64): `ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer. `
Date: Tue, 15 Nov 2022 13:57:26 +0000
Message-ID: <200497.c1315345422@nixpkgs.nixlore.dev>
In-Reply-To: <200497@nixpkgs.nixlore.dev>
References: <200497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200497#issuecomment-1315345422
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Thanks but I'm a bit lost as I'm neither a chromium nor an hardware expert: with `--use-gl=desktop` am I using hardware acceleration or llvmpipe or sonething else? (This option does make chromium work in the raspberry) Do you mean that I should, somehow, disable systemwide the raspberry pi's hardware drivers? If so how? What would be the benefit over using `--use-gl=desktop`?
