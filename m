From: "googleson78" <googleson78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel: PATH differs between ctx.actions.run and ctx.actions.run_shell
Date: Tue, 07 Jun 2022 12:37:42 +0000
Message-ID: <94222.c1148610993@nixpkgs.nixlore.dev>
In-Reply-To: <94222@nixpkgs.nixlore.dev>
References: <94222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94222#issuecomment-1148610993
X-GitHub-Login: googleson78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Writing here so that my temporary knowledge is not lost - `--incompatible_strict_action_env` might not work properly with a bazel from nixpkgs (it doesn't seem to be working for me), possibly due to [this patch](https://github.com/NixOS/nixpkgs/blob/236cc2971ac72acd90f0ae3a797f9f83098b17ec/pkgs/development/tools/build-managers/bazel/bazel_5/actions_path.patch).
