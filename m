From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracula-qt5-theme: init at unstable-2022-05-21
Date: Fri, 08 Sep 2023 11:59:08 +0000
Message-ID: <253233.r1617330627@nixpkgs.nixlore.dev>
In-Reply-To: <253233@nixpkgs.nixlore.dev>
References: <253233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253233#pullrequestreview-1617330627
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Basically the following configuration should be required
```
qt.platformTheme="qt5ct"
environment.pathsToLink = "/share" （Enabled in most desktop environments
```

Reviewed-by: wineee <wineee@users.noreply.github.com>
