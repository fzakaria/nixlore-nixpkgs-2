From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Wed, 17 Aug 2022 16:16:17 +0000
Message-ID: <187133.c1218231759@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1218231759
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, interestingly enough, it seems like there is actually a list with these packages:
```console
[nix-shell:/nix/store/m29xlq7b805hql50rh7q7wc3g6ildw0g-dotnet-sdk-7.0.100-preview.7.22377.5]$ grep -RI "Microsoft.AspNetCore.App.Runtime.linux-x64" .
./shared/Microsoft.AspNetCore.App/7.0.0-preview.7.22376.6/Microsoft.AspNetCore.App.deps.json:      "Microsoft.AspNetCore.App.Runtime.linux-x64/7.0.0-preview.7.22376.6": {
./shared/Microsoft.AspNetCore.App/7.0.0-preview.7.22376.6/Microsoft.AspNetCore.App.deps.json:    "Microsoft.AspNetCore.App.Runtime.linux-x64/7.0.0-preview.7.22376.6": {
```
will look further into it

Update: it is actually not a complete list, I'll just go the manual route instead.
