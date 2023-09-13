From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: `update.py add` doesn't add the plugins to `generated.nix`
Date: Wed, 13 Sep 2023 13:33:59 +0000
Message-ID: <232078.c1717647418@nixpkgs.nixlore.dev>
In-Reply-To: <232078@nixpkgs.nixlore.dev>
References: <232078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232078#issuecomment-1717647418
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the update script can evaluate the generated file into a structure (which it then can regenerate the same exact file), and to add a single plugin without updating the rest, it just needs to add to the structure and generate the new file.

Another option is to adopt json, which should be a lot faster to parse (compared to evaluating nix code), but it would require a little more indirection on the nix side
