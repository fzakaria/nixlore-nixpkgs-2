From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.sentry-sdk` build failure on x86_64-linux as of `891d0226`
Date: Wed, 20 Apr 2022 06:52:15 +0000
Message-ID: <169130.c1103533609@nixpkgs.nixlore.dev>
In-Reply-To: <169130@nixpkgs.nixlore.dev>
References: <169130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169130#issuecomment-1103533609
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding an override in sentry-sdk for those two packages could lead to potential breakages due to dual imports of two different werkzeug or flask imports in packages, which import sentry-sdk and one of the two packages.

Module can't have overrides. Thus, till the issues are fixed by upstream the failing tests should be disabled.
