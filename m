From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: use private tmp for service unit
Date: Sun, 16 Apr 2023 02:24:52 +0000
Message-ID: <125865.r1386646787@nixpkgs.nixlore.dev>
In-Reply-To: <125865@nixpkgs.nixlore.dev>
References: <125865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125865#pullrequestreview-1386646787
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

According to https://github.com/restic/restic/blob/master/doc/manual_rest.rst#temporary-files, restic do make use of `$TMPDIR` to store temporary but supposedly sensitive files, and it's unlikely anyone need to backup files under `/tmp`.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
