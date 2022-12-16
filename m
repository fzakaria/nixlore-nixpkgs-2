From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 16 Dec 2022 10:57:50 +0000
Message-ID: <188002.c1354554135@nixpkgs.nixlore.dev>
In-Reply-To: <188002@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#issuecomment-1354554135
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case we could ignore duplicates instead of throwing

Do not needed ignore duplicate modules. If nginx is built with redundant modules, it will work unpredictably.

I'll try it in another PR.
