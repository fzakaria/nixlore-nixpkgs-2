From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: magma
Date: Fri, 10 Mar 2023 02:36:16 +0000
Message-ID: <220357.c1463146602@nixpkgs.nixlore.dev>
In-Reply-To: <220357@nixpkgs.nixlore.dev>
References: <220357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220357#issuecomment-1463146602
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know it's still a draft @bcdarwin but can you try building again with https://github.com/NixOS/nixpkgs/pull/220402? I think it should fix your issue.

Unrelated, but if you're building anything from source and you want faster builds I *highly* recommend specifying the single compute capability you need to build for (like I do here https://github.com/NixOS/nixpkgs/issues/220357#issuecomment-1462465787) because it results in massively faster builds. HEAD right now builds for 14 different capabilities and that PR gets it down to 8, but it's much faster to build for just one.
