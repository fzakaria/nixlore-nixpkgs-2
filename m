From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discourseAllPlugins: init discourse-checklist, discourse-data-explorer, discourse-migratepassword
Date: Thu, 05 Aug 2021 20:26:06 +0000
Message-ID: <132470.rc683763817@nixpkgs.nixlore.dev>
In-Reply-To: <132470.rc683761975@nixpkgs.nixlore.dev>
References: <132470@nixpkgs.nixlore.dev> <132470.rc683761975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132470#discussion_r683763817
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/update.py b/pkgs/servers/web-apps/discourse/update.py
> @@ -187,9 +187,13 @@ def update_plugins():
> [...]
>      plugins = [
> +        {'name': 'discourse-calendar'},
>          {'name': 'discourse-canned-replies'},
> +        {'name': 'discourse-checklist'},
> +        {'name': 'discourse-data-explorer'},
>          {'name': 'discourse-github'},
>          {'name': 'discourse-math'},
> +        {'name': 'discourse-migratepassword'},

Should be resolved in latest force push.
