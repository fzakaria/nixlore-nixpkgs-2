From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3 fails to build with musl
Date: Mon, 26 Jul 2021 10:16:18 +0000
Message-ID: <131557.c886569353@nixpkgs.nixlore.dev>
In-Reply-To: <131557@nixpkgs.nixlore.dev>
References: <131557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131557#issuecomment-886569353
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like this LTO option is risky and should default to false except for a few very specific cases (that we tested).
