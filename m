From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runCommand fails when using __structuredAttrs
Date: Mon, 20 Feb 2023 21:02:01 +0000
Message-ID: <213641.c1437539268@nixpkgs.nixlore.dev>
In-Reply-To: <213641@nixpkgs.nixlore.dev>
References: <213641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213641#issuecomment-1437539268
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me

that error you're getting is from before structuredAttrs support was added, structuredAttrs currently only works on master/unstable.
