From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Wed, 04 Jan 2023 13:11:47 +0000
Message-ID: <208023.rc1061467895@nixpkgs.nixlore.dev>
In-Reply-To: <208023.patch.0092b9bc72e7@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev> <208023.patch.0092b9bc72e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#discussion_r1061467895
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/tuifimanager/default.nix b/pkgs/applications/file-managers/tuifimanager/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  pythonImportsCheck = [ "TUIFIManager" ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "A cross-platform terminal-based termux-oriented file manager (and component), meant to be used with a Uni-Curses project or as is. This project is mainly an attempt to get more attention to the Uni-Curses project";

```suggestion
    description = "A cross-platform terminal-based termux-oriented file manager";
    longDescription = ''
      A cross-platform terminal-based termux-oriented file manager (and component), 
      meant to be used with a Uni-Curses project or as is. This project is mainly an
      attempt to get more attention to the Uni-Curses project.
    '';
```
