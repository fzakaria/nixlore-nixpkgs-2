From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phosh: Night Light feature doesn't work
Date: Thu, 20 May 2021 06:27:28 +0000
Message-ID: <123772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123772
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming gnome settings services are working, see https://github.com/NixOS/nixpkgs/issues/123735#issuecomment-844726397

Enabling the feature shows this error message in the log:

```
May 20 02:16:50 toddflanders .gsd-color-wrap[1897]: unable to get EDID for xrandr-DSI-1: unable to get EDID for output
```

I haven't taken the time to investigate further. It looks like that, at least as far as phosh is concerned, it's asking nicely for the night light to apply.

cc @zhaofengli @dotlambda @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123772
