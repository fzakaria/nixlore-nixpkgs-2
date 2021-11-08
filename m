From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 7zz: 21.01 -> 21.04
Date: Mon, 08 Nov 2021 19:38:57 +0000
Message-ID: <145031.rc745036231@nixpkgs.nixlore.dev>
In-Reply-To: <145031.patch.fc7f1c7792fd@nixpkgs.nixlore.dev>
References: <145031@nixpkgs.nixlore.dev> <145031.patch.fc7f1c7792fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145031#discussion_r745036231
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -1,47 +1,45 @@
> [...]
> -    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "armv7l-linux" ];
> -    maintainers = with maintainers; [ anna328p ];
> +  meta = with lib; {
> +    description = "Command line archiver utility";
> +    homepage = "https://7zip.org";
> +    license = licenses.lgpl21Only;
> +    maintainers = with maintainers; [ anna328p peterhoeg ];
> +    platforms = platforms.linux;

Not necessary for this PR, but it is possible to support macOS :thinking: ?
