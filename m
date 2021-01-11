From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules-closure.sh: don't fail if firmware is missing
Date: Mon, 11 Jan 2021 17:46:37 +0000
Message-ID: <109030.c758114105@nixpkgs.nixlore.dev>
In-Reply-To: <109030@nixpkgs.nixlore.dev>
References: <109030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109030#issuecomment-758114105
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way:
Do we have a way for builders to properly report warnings like this short of aborting the build (maybe logging to stderr or something)?
Would be cool if they would show up more prominently (colors or some sort of markup) in the build logs.
