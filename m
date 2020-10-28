From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-next: new function to ease testing the newest kernels
Date: Wed, 28 Oct 2020 22:04:57 +0000
Message-ID: <98865.c718235423@nixpkgs.nixlore.dev>
In-Reply-To: <98865@nixpkgs.nixlore.dev>
References: <98865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865#issuecomment-718235423
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integrated `lib.fakeSha256` and reworked the version part. It is now constructed by using the branch (e.g. `5.10`) and the release candidate name (e.g. `rc1`).

Mandatory:
- `date`
- `sha256`

Optional:
- `extraMeta.branch`
- `extraMeta.rc`
