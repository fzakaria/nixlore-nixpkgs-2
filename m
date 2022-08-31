From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-sdk_3 broken build
Date: Wed, 31 Aug 2022 19:38:10 +0000
Message-ID: <172558.c1233345126@nixpkgs.nixlore.dev>
In-Reply-To: <172558@nixpkgs.nixlore.dev>
References: <172558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172558#issuecomment-1233345126
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~im still getting ICU error :(~ fixed by adding `DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=true` envvar
