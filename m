From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher: init at 0.9.0
Date: Thu, 18 May 2023 14:01:55 +0000
Message-ID: <232256.c1553106345@nixpkgs.nixlore.dev>
In-Reply-To: <232256@nixpkgs.nixlore.dev>
References: <232256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232256#issuecomment-1553106345
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VergeDX could you try to compile client with `-DBUILD_WEBVIEW=OFF` and login into xbox account with msa-ui-qt? [Cmake says the webview is used for login into xbox](https://github.com/minecraft-linux/mcpelauncher-manifest/blob/85b224c5985f138663095092bb66504fc81d6a88/CMakeLists.txt#L101).
