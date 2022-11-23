From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 3.1 is EOL
Date: Wed, 23 Nov 2022 19:27:47 +0000
Message-ID: <202572.c1325562368@nixpkgs.nixlore.dev>
In-Reply-To: <202572@nixpkgs.nixlore.dev>
References: <202572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202572#issuecomment-1325562368
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the alternative to `python-language-server` then? I use it personally, for example.

And as for `baget`: is there any work done on the upstream to migrate it? Or should we remove the package as the upstream is not maintained?

I remember @IvarWithoutBones attempted to add a warning for .NET 5 in https://github.com/NixOS/nixpkgs/pull/175354 but it could not be merged, since throwing warnings caused ofborg to fail.
