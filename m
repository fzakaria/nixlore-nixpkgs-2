From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chaining luks mounts with one passphrase followed by keyfile devices doesn't work out of the box
Date: Mon, 15 Aug 2022 12:18:30 +0000
Message-ID: <184869.c1214948263@nixpkgs.nixlore.dev>
In-Reply-To: <184869@nixpkgs.nixlore.dev>
References: <184869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184869#issuecomment-1214948263
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, my boot isn't encrypted. It would be great to have a script that mounts the encrypted drives in initrd in a documented path e.g /mnt/<name> from fileSystems.<name> . The alternative might be mounting them directly under / but I'm not sure that's a good idea.
