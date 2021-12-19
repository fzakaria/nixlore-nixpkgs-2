From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfstudio: init at 2021.1.1
Date: Sun, 19 Dec 2021 15:45:40 +0000
Message-ID: <151287.rc771966981@nixpkgs.nixlore.dev>
In-Reply-To: <151287.r835877041@nixpkgs.nixlore.dev>
References: <151287@nixpkgs.nixlore.dev> <151287.r835877041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151287#discussion_r771966981
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/pdfstudio.desktop b/pkgs/applications/misc/pdfstudio/pdfstudio.desktop
> @@ -0,0 +1,9 @@
> +[Desktop Entry]

There is actually a function to generate such files (`makeDesktopItem`) on the fly. Please also remove the png logo. This should be directly available from unpacked debian package  (`opt/pdfstudio2021/.install4j/pdfstudio2021.png`).
