From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Wed, 21 Feb 2024 04:24:55 +0000
Message-ID: <190129.c1955866504@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1955866504
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now includes 9.0 preview 1, but it's not tested on all platforms yet.  The binary SDKs (which are used for bootstrap) don't currently build on darwin with sandboxing, and the only box I have access to has it enabled. 

Abstracting the source build over both 8 and 9 led me to make some things more robust (e.g. replacing patches with `xmlstarlet`), and to simplify dependency fetching so it only uses a single dependency file.
