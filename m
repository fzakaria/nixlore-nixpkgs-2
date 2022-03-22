From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add misskey package and module
Date: Tue, 22 Mar 2022 00:20:03 +0000
Message-ID: <161855.rc831651368@nixpkgs.nixlore.dev>
In-Reply-To: <161855.patch.5a588563dd9c@nixpkgs.nixlore.dev>
References: <161855@nixpkgs.nixlore.dev> <161855.patch.5a588563dd9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161855#discussion_r831651368
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/misskey.xml b/nixos/modules/services/networking/misskey.xml
> @@ -0,0 +1,103 @@
> +<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="misskey">

Looks like the outermost element should be a `<chapter  xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="misskey">`, otherwise the manual doesn't build
