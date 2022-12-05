From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium-{desktop,server}: 0.56.2 -> 0.57.3
Date: Mon, 05 Dec 2022 22:26:16 +0000
Message-ID: <204680.c1338265861@nixpkgs.nixlore.dev>
In-Reply-To: <204680@nixpkgs.nixlore.dev>
References: <204680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204680#issuecomment-1338265861
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a fix for #76567, that supersedes  #159673

This is based on a check added in https://github.com/zadam/trilium/commit/c11cf41f305018af76c4deea1c8695cdc4cc6610 avoiding having to unpack, patch and repack the electron asar archive.

As it's just a single `rm` in a postPatch hook I think it makes sense to review it in this PR together with the update, otherwise feel feel free to tell me if it should be split.
