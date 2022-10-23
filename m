From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sublime Text needs libcurl dependency
Date: Sun, 23 Oct 2022 21:37:54 +0000
Message-ID: <146635.c1288206872@nixpkgs.nixlore.dev>
In-Reply-To: <146635@nixpkgs.nixlore.dev>
References: <146635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146635#issuecomment-1288206872
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blakat360 This issue was fixed in b1239b8d486135eb0696743578fbadc052235e72 which is in NixOS 22.05, but you seem to be using an earlier version (21.11). You'll need to upgrade to get this fix. I don't think including `curl` in the shell `buildInputs` will properly make it available to the sublime package.
