From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/switch-to-configuration: Major script cleanup
Date: Thu, 17 Mar 2022 11:06:18 +0000
Message-ID: <164034.rc829001879@nixpkgs.nixlore.dev>
In-Reply-To: <164034.rc825923828@nixpkgs.nixlore.dev>
References: <164034@nixpkgs.nixlore.dev> <164034.rc825923828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164034#discussion_r829001879
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -470,13 +471,13 @@ sub handleModifiedUnit {
> [...]
>  
>  %unitsToRestart = map { $_ => 1 }
> -    split('\n', read_file($restartListFile, err_mode => 'quiet') // "");
> +    split("\n", read_file($restartListFile, err_mode => "quiet") // "");
>  
>  %unitsToReload = map { $_ => 1 }
> -    split('\n', read_file($reloadListFile, err_mode => 'quiet') // "");
> +    split("\n", read_file($reloadListFile, err_mode => "quiet") // "");

A later commit does exactly that ;)
