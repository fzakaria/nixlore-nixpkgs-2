From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] chia: init at 1.1.5
Date: Mon, 10 May 2021 23:28:47 +0000
Message-ID: <122324.rc629745966@nixpkgs.nixlore.dev>
In-Reply-To: <122324.patch.895e99cb20bd@nixpkgs.nixlore.dev>
References: <122324@nixpkgs.nixlore.dev> <122324.patch.895e99cb20bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122324#discussion_r629745966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/concurrent-log-handler/default.nix b/pkgs/development/python-modules/concurrent-log-handler/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pythonImportsCheck = [
> +    "concurrent_log_handler"
> +  ];
> +
> +  doCheck = false; # upstream has no tests
> +
> +  meta = with lib; {
> +    description = "Python logging handler that allows multiple processes to safely write to the same log file concurrently. This module extends the standard RotatingFileHandler functionality, and can be use as a drop-in replacement for that logging class.";

Description should be concise. Please use `longDescription` for lengthy descriptions.
