From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add option to set GUI credentials
Date: Wed, 23 Mar 2022 11:06:16 +0000
Message-ID: <121811.c1076239338@nixpkgs.nixlore.dev>
In-Reply-To: <121811@nixpkgs.nixlore.dev>
References: <121811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121811#issuecomment-1076239338
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the next iteration of this PR should read the password from an arbitrary path at runtime. Then people can either keep the secret completely out of the nix store, or not, depending on their threat model.
