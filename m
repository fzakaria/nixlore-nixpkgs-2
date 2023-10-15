From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csh: init at 20230828
Date: Sun, 15 Oct 2023 09:12:07 +0000
Message-ID: <260470.rc1359838883@nixpkgs.nixlore.dev>
In-Reply-To: <260470.rc1359801828@nixpkgs.nixlore.dev>
References: <260470@nixpkgs.nixlore.dev> <260470.rc1359801828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260470#discussion_r1359838883
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csh/package.nix b/pkgs/by-name/cs/csh/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      maintainers = [maintainers.cafkafk];
> +      mainProgram = "csh";
> +      platforms = ["aarch64-linux" "x86_64-linux"];
> +    };
> +
> +    passthru = {
> +      shellPath = "/bin/csh";
> +    };

Finding the version of the binary seems super tricky, see e.g. https://stackoverflow.com/questions/14259723/how-can-i-determine-my-csh-version and https://www.commandlinux.com/man-page/man1/bsd-csh.1.html (not to be confused with many of the version that go by the name "csh" but are just shims for "tcsh")
