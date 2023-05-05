From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Fri, 05 May 2023 22:52:33 +0000
Message-ID: <229159.c1536868572@nixpkgs.nixlore.dev>
In-Reply-To: <229159@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#issuecomment-1536868572
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, let's not continue to do breaking changes, we are in a **stabilization period**. As per @Ma27 remark, let's restore the previous behavior on `createLocally` and you can do those changes *after the branch-off*, which will happen soon.
