From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: n8n: fails to start on aarch64
Date: Thu, 29 Apr 2021 02:50:57 +0000
Message-ID: <119687.c828906491@nixpkgs.nixlore.dev>
In-Reply-To: <119687@nixpkgs.nixlore.dev>
References: <119687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119687#issuecomment-828906491
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Scratch that, I think the error message for that issue is a bit different. There's talk [here](https://help.dreamhost.com/hc/en-us/articles/360029083351-Installing-a-custom-version-of-NVM-and-Node-js) of fixing this specific error via the attributes of the node executable, e.g. `setfattr -n user.pax.flags -v "mr" $(find $NVM_DIR -type f -iname "node" -o -iname "npm" -o -iname "npx")`.

I am not sure is matches the nix store requirements
