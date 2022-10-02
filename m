From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: move license files to the proper folder
Date: Sun, 02 Oct 2022 19:32:34 +0000
Message-ID: <194061.c1264716402@nixpkgs.nixlore.dev>
In-Reply-To: <194061@nixpkgs.nixlore.dev>
References: <194061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194061#issuecomment-1264716402
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good to me.
> 
> There is still a `dotnet` file at the root of the directory though. Do we want to move the binary to `bin/` instead of having a symlink from `$out/bin/dotnet` to `$out/dotnet`?

That does make more sense to me, not sure why it wasn't done in the first place.
