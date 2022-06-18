From: "k-u-bux" <k-u-bux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flatpak update throws GLib-GIO:ERROR on NixOS 22.05
Date: Sat, 18 Jun 2022 15:05:17 +0000
Message-ID: <177847.c1159480031@nixpkgs.nixlore.dev>
In-Reply-To: <177847@nixpkgs.nixlore.dev>
References: <177847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177847#issuecomment-1159480031
X-GitHub-Login: k-u-bux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is resolved: the cause was an empty HTTP_PROXY variable.
