From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: set unshareIpc and unsharePid to false
Date: Sat, 29 Oct 2022 15:07:25 +0000
Message-ID: <198384.r1161001060@nixpkgs.nixlore.dev>
In-Reply-To: <198384@nixpkgs.nixlore.dev>
References: <198384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198384#pullrequestreview-1161001060
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works correctly. Also allows Overwatch 2 to launch correctly. (Unrelated, but you also need `wine-tkg` at or after this git hash: https://github.com/Frogging-Family/wine-tkg-git/commit/96fcdb964ca46713e1eac98ba64e87ab75349ea5)

Fixes #195126

Reviewed-by: soupglasses <soupglasses@users.noreply.github.com>
