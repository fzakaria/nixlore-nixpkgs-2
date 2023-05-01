From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-dev: init at 7.0.0
Date: Mon, 01 May 2023 21:49:33 +0000
Message-ID: <227053.rc1181919406@nixpkgs.nixlore.dev>
In-Reply-To: <227053.patch.2635a97aacc7@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev> <227053.patch.2635a97aacc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053#discussion_r1181919406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zotero-dev/fetchxul.patch b/pkgs/applications/office/zotero-dev/fetchxul.patch
> @@ -0,0 +1,145 @@
> [...]
> +-		cp "$CALLDIR/linux/updater-$arch" "$APPDIR"/updater
> ++		#cp "$CALLDIR/linux/updater$arch" "$APPDIR"/updater
> + 
> + 		# Copy PDF tools and data
> +-		cp "$CALLDIR/pdftools/pdftotext-linux-$arch" "$APPDIR/pdftotext"
> +-		cp "$CALLDIR/pdftools/pdfinfo-linux-$arch" "$APPDIR/pdfinfo"
> ++		#cp "$CALLDIR/pdftools/pdftotext-linux-$arch" "$APPDIR/pdftotext"
> ++		#cp "$CALLDIR/pdftools/pdfinfo-linux-$arch" "$APPDIR/pdfinfo"

```suggestion
```
removing the line is cleaner and indicates our intents better
