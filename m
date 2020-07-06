From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: fix warning due to missing LD_LIBRARY_PATH
Date: Mon, 06 Jul 2020 19:10:46 +0000
Message-ID: <92463.c654415501@nixpkgs.nixlore.dev>
In-Reply-To: <92463@nixpkgs.nixlore.dev>
References: <92463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92463#issuecomment-654415501
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, let's please not use `LD_LIBRARY_PATH` - `autopatchelfHook` should be way cleaner.
