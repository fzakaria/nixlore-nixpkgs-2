From: "tupakkatapa" <tupakkatapa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeInitrdNG: malformed squashfs images when filesize exceeds 2GB
Date: Sat, 23 Mar 2024 13:46:29 +0000
Message-ID: <203593.c2016500062@nixpkgs.nixlore.dev>
In-Reply-To: <203593@nixpkgs.nixlore.dev>
References: <203593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203593#issuecomment-2016500062
X-GitHub-Login: tupakkatapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is exactly what we are currently using as a workaround. It required some changes to the stage-1-init script: https://github.com/majbacka-labs/nixpkgs/commits/patch-init1sh. It should be stated that this does not have anything to do with fixing kexec, which is annoying since I would like to have both functionalities for the same output format.

If you are also convinced that this does not directly relate to nixpkgs, as far as I am concerned, this issue should be closed.
