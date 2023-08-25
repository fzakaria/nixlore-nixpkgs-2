From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsar: 1.107.1 -> 1.108.0
Date: Fri, 25 Aug 2023 23:26:03 +0000
Message-ID: <251469.r1596597722@nixpkgs.nixlore.dev>
In-Reply-To: <251469@nixpkgs.nixlore.dev>
References: <251469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251469#pullrequestreview-1596597722
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Built and ran on both `x86_64-Linux` and `aarch64-Linux`

Small detail: This update is already too late, but next version will probably need further modifications. Upstream added a `ppm` binary (which is just another name for `apm`). We were already symlinking as `ppm` (after discussion with upstream), but we might need to edit the symlink to now refer to the *real* `ppm` (where `apm` could face a removal)

Reviewed-by: COLAMAroro <COLAMAroro@users.noreply.github.com>
