From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gpu-screen-recorder_1.0.0_(2022-03-23)_?= =?utf-8?q?=E2=86=92_2023-08-15?=
Date: Wed, 30 Aug 2023 14:13:59 +0000
Message-ID: <249654.c1699270193@nixpkgs.nixlore.dev>
In-Reply-To: <249654@nixpkgs.nixlore.dev>
References: <249654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249654#issuecomment-1699270193
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver Yeah the password prompt is specifically for monitor capture, and on wayland there is no window capture option so you dont have any option to avoid the password prompt otherwise. There is no way to capture the monitor on amd/intel without root access on x11 (consistently across desktop environments/window managers), so this setcap option is the only way to make it nicer to use.
