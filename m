From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] duplicity: 0.8.20 -> 0.8.23
Date: Tue, 16 Aug 2022 10:59:24 +0000
Message-ID: <186934.c1216480388@nixpkgs.nixlore.dev>
In-Reply-To: <186934@nixpkgs.nixlore.dev>
References: <186934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186934#issuecomment-1216480388
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

duplicity is currently [unusable with s3 in stable](https://github.com/NixOS/nixpkgs/pull/178658), [because of `boto`](https://gitlab.com/duplicity/duplicity/-/issues/16#note_406491139) - this update will [make `boto3` the default s3 engine](https://gitlab.com/duplicity/duplicity/-/blob/main/CHANGELOG.md?plain=1#L77) so it should automagically fix the issue.
