From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kakounePlugins:_use_vim=E2=80=99s_update.py_scr?= =?utf-8?q?ipt_to_generate_plugins?=
Date: Mon, 15 Mar 2021 22:42:09 +0000
Message-ID: <108363.c799803374@nixpkgs.nixlore.dev>
In-Reply-To: <108363@nixpkgs.nixlore.dev>
References: <108363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108363#issuecomment-799803374
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `jdugan6240/powerline.kak` doesn't exist anymore. He was originally supposed to take over maintainership from `andreyorst/powerline.kak`, but it appears it has actually shifted back the original location recently.

Just need to change [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names#L12) to `andreyorst/powerline.kak`, or if another maintainer has been chosen that I'm not aware of, to the new maintainer's location.
