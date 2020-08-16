From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nginx: update nginxMainline and nginxModules
Date: Sun, 16 Aug 2020 12:50:09 +0000
Message-ID: <95573.c674522783@nixpkgs.nixlore.dev>
In-Reply-To: <95573@nixpkgs.nixlore.dev>
References: <95573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95573#issuecomment-674522783
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Original name `ngx_cache_purge`
> 
> Fair enough. This still breaks backwards compatibility without any warnings though. Idk how `nginxModules` interacts with something like `aliases.nix`, but this change should definitely be documented somewhere and/or throw some warning/error like "fastcgi-cache-purge was renamed to cache-purge", because configs which use this will just break otherwise.
> 
> > Easy to view what modules nginx is built with.
> 
> You mean because of the `--add-module` lines? Alright.

Added to release-notes. Variant with `aliases.nix` not working. Error: 
```
error: Alias nginxModules is still in all-packages.nix
```



> You mean because of the `--add-module` lines? Alright.

Yes.
