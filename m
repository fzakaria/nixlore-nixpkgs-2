From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless-ng: Fix /proc access for service
Date: Sun, 29 Aug 2021 10:47:44 +0000
Message-ID: <136092.c907769828@nixpkgs.nixlore.dev>
In-Reply-To: <136092@nixpkgs.nixlore.dev>
References: <136092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136092#issuecomment-907769828
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the paperless-ng-web service doesn't need to access /proc/stat. Do you want to change that only -server and -consumer can access it?
