From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: more precise dependency ignorance
Date: Tue, 05 Apr 2022 20:09:40 +0000
Message-ID: <167397.c1089278373@nixpkgs.nixlore.dev>
In-Reply-To: <167397@nixpkgs.nixlore.dev>
References: <167397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167397#issuecomment-1089278373
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review reports that 1080 packages are affected, but only 9 packages actually use `autoPatchelfIgnoreMissingDeps`, and all of those packages build successfully.
