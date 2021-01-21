From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add cgit sub-service
Date: Thu, 21 Jan 2021 07:02:47 +0000
Message-ID: <109915.c764430458@nixpkgs.nixlore.dev>
In-Reply-To: <109915@nixpkgs.nixlore.dev>
References: <109915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109915#issuecomment-764430458
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Unfortunately, none of the existing settings formats can be used here, because the `cgitrc` is not quite an INI (no `[sections]`).  Note that I'm using `lib.generators.toKeyValue` to generate the file instead of `lib.generators.toINI` (as `pkgs.formats.ini` would do).
