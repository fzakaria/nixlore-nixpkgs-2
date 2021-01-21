From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vim plugin script assumes `master` and fails for repos using `main`
Date: Thu, 21 Jan 2021 16:25:38 +0000
Message-ID: <110360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110360
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `./pkgs/misc/vim-plugins/update.py` script assumes branch to always be `master` but now some repos are switching to `main`. I know 0 python but I'll try anyway, but in the meantime I wanted to create an issue for it.

https://github.com/NixOS/nixpkgs/blob/6410340ea92be069fd1ae65b1e79494416946dd8/pkgs/misc/vim-plugins/update.py#L297-L300

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110360
