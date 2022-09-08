From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deno no longer working on darwin due to tinycc being broken
Date: Thu, 08 Sep 2022 13:29:21 +0000
Message-ID: <181982.c1240720250@nixpkgs.nixlore.dev>
In-Reply-To: <181982@nixpkgs.nixlore.dev>
References: <181982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181982#issuecomment-1240720250
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OMG Sorry that I didn't follow the PR correctly. Not only I missed the part you fixed on the derivation of deno, but I saw the tinycc's derivation flagged as `meta.broken = stdenv.isDarwin;` and mistook that it is the same on deno's.
The old message of the beginning of the PR ("tinycc darwin issues were a pain, there's no point holding up this update since it's already broken") also made me confused and gave an idea that this issue was closed by mistake.

Sorry for confusing everyone here, and thank you very much for fixing the problem!
