From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-musicfox: init at 3.6.1
Date: Tue, 31 Jan 2023 03:08:17 +0000
Message-ID: <213399.rc1091380823@nixpkgs.nixlore.dev>
In-Reply-To: <213399.patch.b5158decda21@nixpkgs.nixlore.dev>
References: <213399@nixpkgs.nixlore.dev> <213399.patch.b5158decda21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213399#discussion_r1091380823
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/go-musicfox/default.nix b/pkgs/applications/audio/go-musicfox/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, buildGoModule
> +, clangStdenv
> +, pkg-config
> +, alsa-lib
> +, flac
> +}:
> +
> +# Needs `libobjc` on linux platform.

It's not libobjc that's missing, but objc support as a whole.
```suggestion
# gcc only supports objc on darwin
```
