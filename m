From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: Pass-through CLI args
Date: Mon, 06 Feb 2023 07:51:32 +0000
Message-ID: <162738.c1418650005@nixpkgs.nixlore.dev>
In-Reply-To: <162738@nixpkgs.nixlore.dev>
References: <162738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162738#issuecomment-1418650005
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Yeah, hadn't really had the space to look at this again to see what is still relevant, but have done so now. It looks like everything I wanted to do is already in, one way or another, save for passing-through `$@`, which is important as it allows the user to pass their own JVM args to it (notably you can pass a higher max heap memory setting for modded usage, as later JVM args override earlier ones). I'll replace this with a commit that just does that.
