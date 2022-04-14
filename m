From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: consistent pandoc version
Date: Thu, 14 Apr 2022 08:24:24 +0000
Message-ID: <168598.r941952027@nixpkgs.nixlore.dev>
In-Reply-To: <168598@nixpkgs.nixlore.dev>
References: <168598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168598#pullrequestreview-941952027
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds good, the pandoc in the tag [should already contain](https://github.com/NixOS/nixpkgs/commit/3f71dc8e3426fe77ce1886ec6ba75f5371c3b154) all of our relevant patches (the patch in https://github.com/NixOS/nixpkgs/commit/b0c612766821c65eaa9a9f296547acef9a63755e is only needed for going in the other direction). And we can always replace the tag with a commit when we want to update it.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
