From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torch-bin, torchaudio-bin: Support aarch64-linux
Date: Tue, 21 Feb 2023 19:55:42 +0000
Message-ID: <217497.c1439016409@nixpkgs.nixlore.dev>
In-Reply-To: <217497@nixpkgs.nixlore.dev>
References: <217497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217497#issuecomment-1439016409
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> RuntimeError: DataLoader worker (pid 5329) is killed by signal: Aborted.

I did build tts on aarch64-linux successfully. Please check your `dmesg` for errors related to that kill.
