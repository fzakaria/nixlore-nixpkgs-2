From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monica: init at 4.0.0 & nixos-module
Date: Sat, 08 Apr 2023 13:49:20 +0000
Message-ID: <224212.c1500895898@nixpkgs.nixlore.dev>
In-Reply-To: <224212@nixpkgs.nixlore.dev>
References: <224212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224212#issuecomment-1500895898
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really not sure how to handle the data directory. @rembo10 used symlinks, but that will not work with the sandbox It looks like Laravel apps really want to use the app directory as the storage directory
> 
> Do we have a way to handle that in NixOS? Or should i open an upstream issue? For example, in Nextcloud, we [use an environment variable](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud.nix#L52) to change the config directory, but Monica does not appear to provide an equivalent feature

So, I did try building in the sandbox, and it seems to work? So that's a non-issue
