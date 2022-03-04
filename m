From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.24.2 -> 0.24.4
Date: Fri, 04 Mar 2022 13:28:20 +0000
Message-ID: <162215.rc819568968@nixpkgs.nixlore.dev>
In-Reply-To: <162215@nixpkgs.nixlore.dev>
References: <162215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162215#discussion_r819568968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/test.patch b/pkgs/applications/terminal-emulators/kitty/test.patch
> @@ -0,0 +1,32 @@
> [...]
> ++            self.ae(pty.last_cmd_output(), q)
> +             self.ae(pty.callbacks.titlebuf[-1], '~')
> +             pty.callbacks.clear()
> +             pty.send_cmd_to_child('mkdir test && ls -a')
> +diff --git a/shell.nix b/shell.nix
> +index 4e5744fd..78c83dd8 100644
> +--- a/shell.nix
> ++++ b/shell.nix

Can we use the shell at all?
