From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: improve performance by enabling OpenGL for java2d
Date: Tue, 14 Jul 2020 09:35:16 +0000
Message-ID: <93075.r447946948@nixpkgs.nixlore.dev>
In-Reply-To: <93075@nixpkgs.nixlore.dev>
References: <93075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93075#pullrequestreview-447946948
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Tested with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 93075"`.

Without this fix it is barely usable on less performant hardware. So maybe also backport it. Not sure if anyone uses it.

Here is a bathroom:
![Klo](https://user-images.githubusercontent.com/91113/87409926-f05bd200-c5c5-11ea-96b9-064da03f9121.png)

Reviewed-by: davidak <davidak@users.noreply.github.com>
