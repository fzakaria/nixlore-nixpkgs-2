From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGraalvmNativeImage causing overrideAttrs to be ignored
Date: Thu, 16 Mar 2023 17:00:54 +0000
Message-ID: <216787.c1472358596@nixpkgs.nixlore.dev>
In-Reply-To: <216787@nixpkgs.nixlore.dev>
References: <216787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216787#issuecomment-1472358596
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed this when trying to override Go packages. Python modules have the `overridePythonAttrs` for this purpose. Maybe other language frameworks should do that too?

This bug was fixed in #216855. I think you may open another bug for Go packages.

Closing this ticket.
