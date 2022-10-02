From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.buildVimPlugin: hard error if called without pname+version
Date: Sun, 02 Oct 2022 13:54:48 +0000
Message-ID: <194069.c1264649627@nixpkgs.nixlore.dev>
In-Reply-To: <194069@nixpkgs.nixlore.dev>
References: <194069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194069#issuecomment-1264649627
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't agree with erring when calling without `version` because not all calls to this function are generated.
