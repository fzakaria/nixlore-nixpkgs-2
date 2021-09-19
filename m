From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fishnet fails to build: autoPatchelfHook could not satisfy dependency...
Date: Sun, 19 Sep 2021 02:39:01 +0000
Message-ID: <138377.c922406002@nixpkgs.nixlore.dev>
In-Reply-To: <138377@nixpkgs.nixlore.dev>
References: <138377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138377#issuecomment-922406002
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fishnet-assets is archived; fishnet's builtin stockfish and fairy-stockfish are now submodules built from source. So I think we can just get rid of fishnet.assets entirely. I think the only hard part is adjusting their build script so it doesn't try to download the NNUE file.
