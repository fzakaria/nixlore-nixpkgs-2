From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.hypothesis: move documentation to passthru to reduce dependencies
Date: Wed, 24 May 2023 00:39:14 +0000
Message-ID: <233447.c1560298126@nixpkgs.nixlore.dev>
In-Reply-To: <233447@nixpkgs.nixlore.dev>
References: <233447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233447#issuecomment-1560298126
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. As far as I can tell, build closure size is normally is not considered a factor, but you got rid of `enableDocumentation` which is nice.
