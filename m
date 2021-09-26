From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_16-bin: 1.6.2 -> 1.6.3
Date: Sun, 26 Sep 2021 14:49:49 +0000
Message-ID: <139538.c927318185@nixpkgs.nixlore.dev>
In-Reply-To: <139538@nixpkgs.nixlore.dev>
References: <139538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139538#issuecomment-927318185
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun 26 Sep 2021, Rik Huijzer wrote:
> 
> What is the reason that one of the patches could be removed?

The test that was disabled has been fixed upstream:

    https://github.com/JuliaLang/julia/commit/3e8eb9e8deb72f5bf231dbde3a48eae69c558947

I added a link in the commit message for this too. With the patch removed things are passing just fine for me sandboxed locally, so I am pretty happy to have the workaround gone.
