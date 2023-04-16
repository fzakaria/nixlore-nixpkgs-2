From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord-vencord: init at 4.1.1
Date: Sun, 16 Apr 2023 15:13:18 +0000
Message-ID: <226343.rc1167962035@nixpkgs.nixlore.dev>
In-Reply-To: <226343.rc1167957831@nixpkgs.nixlore.dev>
References: <226343@nixpkgs.nixlore.dev> <226343.rc1167957831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226343#discussion_r1167962035
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord.nix
> @@ -0,0 +1,23 @@
> +{
> +  runCommand,
> +  lib,
> +  curl,
> +  p7zip,
> +}:
> +# Fetchzip doesn't recognize the crx file as zip.

I don't have control over the filename from the url since it's from the chrome webstore. I couldn't find a way to change the filename after the fetching and before the extracting when using fetchzip. Do you have any idea for what to do about it?
