From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `callPackage` priority inversion
Date: Mon, 13 Feb 2023 17:58:33 +0000
Message-ID: <216083.c1428406154@nixpkgs.nixlore.dev>
In-Reply-To: <216083@nixpkgs.nixlore.dev>
References: <216083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216083#issuecomment-1428406154
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is the callPackage supposed to know `{ arg ? "from-call-site" }` 

If the callPackage knew that then it'd be more confusing because that arg isn't being passed to callPackage
