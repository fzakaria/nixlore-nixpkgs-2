From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepgit: init at 4.3
Date: Mon, 26 Dec 2022 22:47:16 +0000
Message-ID: <207812.rc1057357153@nixpkgs.nixlore.dev>
In-Reply-To: <207812.rc1057345203@nixpkgs.nixlore.dev>
References: <207812@nixpkgs.nixlore.dev> <207812.rc1057345203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207812#discussion_r1057357153
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/deepgit/default.nix b/pkgs/applications/version-management/deepgit/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A tool to investigate the history of source code";
> +    homepage = "https://www.syntevo.com/deepgit";
> +    changelog = "https://www.syntevo.com/deepgit/changelog.txt";
> +    license = {
> +      fullName = "License Agreement";
> +      url = "${src}/license.html";

digging through their website, no; I could not find anything other than their terms of service publicly available, but this looks like a pretty standard unfree license. there is no provided source, other than java bytecode.
