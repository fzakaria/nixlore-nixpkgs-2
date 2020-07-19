From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jack,pulseaudio: fix pulse connection to jackd service
Date: Sun, 19 Jul 2020 04:29:58 +0000
Message-ID: <93431.c660585258@nixpkgs.nixlore.dev>
In-Reply-To: <93431@nixpkgs.nixlore.dev>
References: <93431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93431#issuecomment-660585258
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have these errors in `systemctl --user status pulseaudio`
```
июл 19 07:27:27 nixos pulseaudio[1179]: E: [pulseaudio] ltdl-bind-now.c: Не удалось открыть модуль module-jack-sink.so: module-jack-sink.so: cannot open shared object file: No such file or directory
июл 19 07:27:27 nixos pulseaudio[1179]: E: [pulseaudio] module.c: Failed to open module "module-jack-sink".
июл 19 07:27:27 nixos pulseaudio[1179]: E: [pulseaudio] ltdl-bind-now.c: Не удалось открыть модуль module-jack-source.so: module-jack-source.so: cannot open shared object file: No such file or directory
июл 19 07:27:27 nixos pulseaudio[1179]: E: [pulseaudio] module.c: Failed to open module "module-jack-source".
```
