From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbmc: init at 5.63.0
Date: Thu, 18 Aug 2022 03:04:51 +0000
Message-ID: <181597.c1218988174@nixpkgs.nixlore.dev>
In-Reply-To: <181597@nixpkgs.nixlore.dev>
References: <181597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181597#issuecomment-1218988174
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks OK to me, since `ls_parse.py` seems more like an internal utility than a binary that should be available to users on `$out/bin`.
