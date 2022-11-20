From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sun, 20 Nov 2022 06:40:18 +0000
Message-ID: <201798.c1321052473@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1321052473
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Adding each of those as dependencies to `buildInputs` (they weren't in there before) didn't fix things. Here's the actual error message - they were all `Permission denied` errors:
> 
> Did you add pkg-config to nativeBuildInputs?

I did have pkg-config in nativeBuildInputs at that time. That comment though was in the context of a prior iteration where I was just building the rust binary, whereas this latest build that succeeds is the full packge. Upstream builds the tool with Python, even though its entrypoint is Rust.
