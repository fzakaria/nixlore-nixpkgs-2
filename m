From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: more precise dependency ignorance
Date: Tue, 05 Apr 2022 20:13:16 +0000
Message-ID: <167397.c1089282894@nixpkgs.nixlore.dev>
In-Reply-To: <167397@nixpkgs.nixlore.dev>
References: <167397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167397#issuecomment-1089282894
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages that depend on `autoPatchelfHook` but don't specify `autoPatchelfIgnoreMissingDeps` also build successfully according to my testing.
