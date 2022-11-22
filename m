From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm17-ce: it's not possible to install graalvm components
Date: Tue, 22 Nov 2022 14:20:30 +0000
Message-ID: <202336.c1323753110@nixpkgs.nixlore.dev>
In-Reply-To: <202336@nixpkgs.nixlore.dev>
References: <202336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202336#issuecomment-1323753110
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to refactor the GraalVM to add all products as separate derivations, and merge them using something like `symlinkJoin` in one unique output.

I kinda have an idea on how to do it, however have zero energy to do it right now.
