From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity cannot use nvidia gpu.
Date: Sun, 30 Jun 2024 17:18:52 +0000
Message-ID: <230851.c2198626376@nixpkgs.nixlore.dev>
In-Reply-To: <230851@nixpkgs.nixlore.dev>
References: <230851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230851#issuecomment-2198626376
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, the reboot didn't help either. For some reason, though, after upgrading to 24.05, everything "just works[tm]" again. So, whatever the issue was, thanks for fixing it (probably)! :)

Thanks to @SomeoneSerge, Nixpkgs 24.05 includes GPU-related changes/fixes to the `apptainer` package and the `programs.singularity` module.
