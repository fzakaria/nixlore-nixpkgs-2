From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: mark meta.broken if cross
Date: Sat, 08 Apr 2023 03:38:45 +0000
Message-ID: <225123.c1500778486@nixpkgs.nixlore.dev>
In-Reply-To: <225123@nixpkgs.nixlore.dev>
References: <225123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225123#issuecomment-1500778486
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The biggest stumbling block is emacs' "dumper", which fundamentally requires executing hostPlatform code in order to create the dump image.

Right, I didn't think about that.
Marking it as broken is the right call.
