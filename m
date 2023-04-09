From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: set version with buildFHSUserEnv argument instead of override
Date: Sun, 09 Apr 2023 17:53:56 +0000
Message-ID: <224589.c1501180392@nixpkgs.nixlore.dev>
In-Reply-To: <224589@nixpkgs.nixlore.dev>
References: <224589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224589#issuecomment-1501180392
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be fixed by making buildFHSEnv take pname + version. What do you think of this: https://github.com/NixOS/nixpkgs/pull/225471
