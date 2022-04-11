From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: remove duplicate definition of `systemd.user.timers`
Date: Mon, 11 Apr 2022 11:03:48 +0000
Message-ID: <168262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168262
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
It's already defined in `systemd/user.nix`.
This is a leftover from #164016 where all `systemd.user` settings were moved to `systemd/user.nix`.

cc: @bobvanderlinden, @flokli, @dasJ, @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168262
base-commit: 42f976f25bcc2cc326082eda3fefe1adc5d344c7
