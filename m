From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: error loading libfuse.so.2
Date: Mon, 17 Jan 2022 02:57:44 +0000
Message-ID: <155278.c1014091393@nixpkgs.nixlore.dev>
In-Reply-To: <155278@nixpkgs.nixlore.dev>
References: <155278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155278#issuecomment-1014091393
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should just need to add libfuse to targetPkgs in the steam/fhsenv.nix
