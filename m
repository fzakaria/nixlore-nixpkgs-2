From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fileSystems: strip trailing slash of mountPoints
Date: Fri, 14 Aug 2020 07:38:41 +0000
Message-ID: <95308.c673936508@nixpkgs.nixlore.dev>
In-Reply-To: <95308@nixpkgs.nixlore.dev>
References: <95308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95308#issuecomment-673936508
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'd prefer if trivial things like these were just corrected automatically.

Preventing duplicates would be a desirable property though.

Would it perhaps be possible to strip the slash earlier, during the merge? I'm not too familiar how these submodules with custom names work and how they're merged unfortunately.
