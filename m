From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: set target architecture to 'generic'
Date: Wed, 22 Feb 2023 12:17:50 +0000
Message-ID: <217668.c1439926229@nixpkgs.nixlore.dev>
In-Reply-To: <217668@nixpkgs.nixlore.dev>
References: <217668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217668#issuecomment-1439926229
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked build log
```
-- target changed from "" to "generic"
...
-- CERES: 2.1.0 (external)
```
target is correctly set, `ceres-solver` is picked up.
