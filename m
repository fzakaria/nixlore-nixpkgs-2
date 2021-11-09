From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: add liburing
Date: Tue, 09 Nov 2021 07:11:12 +0000
Message-ID: <145117.c963873361@nixpkgs.nixlore.dev>
In-Reply-To: <145117@nixpkgs.nixlore.dev>
References: <145117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145117#issuecomment-963873361
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or use this variant:
```
...
, withUseNativeAio ? false, liburing
...
```
And add warning message.
