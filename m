From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingw: Disalbe FORTIFY_SOURCE by default.
Date: Wed, 11 Aug 2021 11:09:23 +0000
Message-ID: <133479.c896736432@nixpkgs.nixlore.dev>
In-Reply-To: <133479@nixpkgs.nixlore.dev>
References: <133479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133479#issuecomment-896736432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In newer versions of mingw, programs compiled with FORTIFY_SOURCE need
to link to libssp or they will have link-time errors.

Would an alternative be to just add libssp or am I missing something?
