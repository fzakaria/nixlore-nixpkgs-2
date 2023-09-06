From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Wed, 06 Sep 2023 16:04:08 +0000
Message-ID: <251706.rc1317517965@nixpkgs.nixlore.dev>
In-Reply-To: <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev> <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#discussion_r1317517965
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +      mkdir -p $out/share/licenses/mozc
> +      cp ../LICENSE $out/share/licenses/mozc/LICENSE
> +      cp data/installer/credits_en.html $out/share/licenses/mozc/Submodules
> +
> +      mkdir -p $out/lib/mozc
> +      cp bazel-bin/server/mozc_server $out/lib/mozc/mozc_server
> +      cp bazel-bin/gui/tool/mozc_tool $out/lib/mozc/mozc_tool
> +

```suggestion
      mkdir -p $out/bin
      cp bazel-bin/unix/emacs/mozc_emacs_helper $out/bin/mozc_emacs_helper

```
Install `mozc_emacs_helper`.
