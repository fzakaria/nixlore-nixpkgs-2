From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: always use shared library from dotnet-sdk
Date: Wed, 24 May 2023 11:46:53 +0000
Message-ID: <233675.c1560970344@nixpkgs.nixlore.dev>
In-Reply-To: <233675@nixpkgs.nixlore.dev>
References: <233675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233675#issuecomment-1560970344
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks fine, but is there anything existing that handles more complex shared library naming conventions? For example, `hostfxr.dll` on windows (I'm not sure if this is the actual name on windows, it just seems like most build systems use both a prefix and suffix to handle this)?

Can you elaborate? `nixpkgs` does not in any way support window builds, so it would be useless to add a case for it.
