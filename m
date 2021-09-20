From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnetCorePackages.net_5_0 is out of date, and out of sync with sdk_5_0
Date: Mon, 20 Sep 2021 09:01:34 +0000
Message-ID: <125735.c922746251@nixpkgs.nixlore.dev>
In-Reply-To: <125735@nixpkgs.nixlore.dev>
References: <125735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125735#issuecomment-922746251
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/138296

What's a bit confusing is that release 5.0.10 includes two SDKs (see https://dotnetcli.blob.core.windows.net/dotnet/checksums/5.0.10-sha.txt
):

- dotnet-sdk-5.0.207
- dotnet-sdk-5.0.401

I do not understand the difference nor why there are two inside the same release.

I have upgraded the dotnet 5 sdk to the latter in nixpkgs.
