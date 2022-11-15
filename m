From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/zsh:_don=E2=80=99t_be_noisy_when_scripts_?= =?utf-8?q?are_run_with_-u?=
Date: Tue, 15 Nov 2022 23:33:14 +0000
Message-ID: <197536.r1181687295@nixpkgs.nixlore.dev>
In-Reply-To: <197536@nixpkgs.nixlore.dev>
References: <197536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197536#pullrequestreview-1181687295
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't seem any harm in doing this. If users are interesting in using `NO_UNSET` then they probably want to focus on the variables that are actually a part of their script so reporting on shell init vars will probably just be a distraction. Good catch.

Reviewed-by: nrdxp <nrdxp@users.noreply.github.com>
