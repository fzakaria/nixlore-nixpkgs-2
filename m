From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapJavaJar: init
Date: Thu, 04 Aug 2022 21:12:23 +0000
Message-ID: <185147.c1205772573@nixpkgs.nixlore.dev>
In-Reply-To: <185147@nixpkgs.nixlore.dev>
References: <185147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185147#issuecomment-1205772573
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other things that might be useful in a build hook include patching native binaries in the .jar and scanning files packed in for references much like I had to add for sweethome3d: https://github.com/NixOS/nixpkgs/pull/171480
