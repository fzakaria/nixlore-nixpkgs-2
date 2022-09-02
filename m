From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minidlna: convert to structural settings
Date: Fri, 02 Sep 2022 19:07:16 +0000
Message-ID: <131261.c1235819805@nixpkgs.nixlore.dev>
In-Reply-To: <131261@nixpkgs.nixlore.dev>
References: <131261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131261#issuecomment-1235819805
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check if the module you're working on has a NixOS test when making changes like this!  As a result of this change, the minidlna test no longer even evaluates.
