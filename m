From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: Add darwin support, upgrade to v4
Date: Sun, 08 Jan 2023 00:50:00 +0000
Message-ID: <193902.c1374673363@nixpkgs.nixlore.dev>
In-Reply-To: <193902@nixpkgs.nixlore.dev>
References: <193902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193902#issuecomment-1374673363
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This leaves the tool using .NET Core 3.1 (which is also EOL) when it actually needs .NET 6, could you make a follow up PR @okpedersen?

EDIT: Nevermind, seems like it's being done in #209593 already, didn't see that one
