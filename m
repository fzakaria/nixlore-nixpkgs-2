From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Sun, 23 Apr 2023 19:30:36 +0000
Message-ID: <227765.rc1174631922@nixpkgs.nixlore.dev>
In-Reply-To: <227765.rc1174596921@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev> <227765.rc1174596921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#discussion_r1174631922
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/darling/default.nix b/pkgs/applications/emulators/darling/default.nix
> @@ -0,0 +1,172 @@
> [...]
> +    sed -i 's|SETUID||g' src/startup/CMakeLists.txt
> +    sed -i 's|SETGID||g' src/external/basic_cmds/CMakeLists.txt
> +  '';
> +
> +  nativeBuildInputs = [
> +    ccWrapperBypass
> +
> +    python2

Neat, thanks for the option!
