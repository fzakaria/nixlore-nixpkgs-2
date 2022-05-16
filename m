From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 5 is EOL
Date: Mon, 16 May 2022 13:24:33 +0000
Message-ID: <173115.c1127671227@nixpkgs.nixlore.dev>
In-Reply-To: <173115@nixpkgs.nixlore.dev>
References: <173115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173115#issuecomment-1127671227
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is at least one package, which currently uses dotnet 5 sdk - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/roslyn/default.nix . So we will need to update it beforehand. 
Btw, I'm not sure if we have any policy regarding packages removal, for nixpkgs in general or specifically for it's dotnet part. @IvarWithoutBones , what do you think?
