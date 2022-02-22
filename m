From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unhandled exception in Pinta 2.0.2 at launch
Date: Tue, 22 Feb 2022 14:16:36 +0000
Message-ID: <161373.c1047841297@nixpkgs.nixlore.dev>
In-Reply-To: <161373@nixpkgs.nixlore.dev>
References: <161373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161373#issuecomment-1047841297
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shouldn't be in `lib`, it should be in `share`. This is the issue.

This can be probably fixed later correctly by setting some setting on `dotnet build`, but since I don't have access to a Linux system for now I will just duplicate the assets for now. Later on I can do a proper fix.
