From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building Python 2 packages with Meson might fail
Date: Mon, 04 Apr 2022 18:39:46 +0000
Message-ID: <167216.c1087888408@nixpkgs.nixlore.dev>
In-Reply-To: <167216@nixpkgs.nixlore.dev>
References: <167216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167216#issuecomment-1087888408
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was bound to happen sometime. It's surprising really we did not see this any sooner with meson though. It's this issue https://github.com/NixOS/nixpkgs/issues/118452.

Workaround in https://github.com/NixOS/nixpkgs/pull/165406/commits/4f30fc6b4d94d1099934dd3629e31c8f658ae86d.
