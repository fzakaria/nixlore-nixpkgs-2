From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: scrub synchronously
Date: Tue, 09 Aug 2022 10:07:57 +0000
Message-ID: <185763.r1066456661@nixpkgs.nixlore.dev>
In-Reply-To: <185763@nixpkgs.nixlore.dev>
References: <185763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185763#pullrequestreview-1066456661
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: on the change. We could add an `ExecStop` that calls `zpool scrub -s` to stop scrubbing when stopping the service but most people will probably use the zpool tool for that anyway.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
