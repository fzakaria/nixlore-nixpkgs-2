From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: init at 1.5.3
Date: Tue, 22 Sep 2020 08:51:52 +0000
Message-ID: <91250.rc492573901@nixpkgs.nixlore.dev>
In-Reply-To: <91250.patch.1f7e5e02703f@nixpkgs.nixlore.dev>
References: <91250@nixpkgs.nixlore.dev> <91250.patch.1f7e5e02703f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91250#discussion_r492573901
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +      ln -s ${adapter}/adapter $out
> +      # Mark that adapter and lldb are installed.
> +      touch $out/platform.ok
> +    '';
> +
> +    dontStrip = true;
> +    dontPatchELF = true;

This would also deserve a comment.
