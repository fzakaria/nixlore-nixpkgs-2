From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairomm_1_16: fix darwin build
Date: Sat, 15 May 2021 18:02:57 +0000
Message-ID: <123020.c841702081@nixpkgs.nixlore.dev>
In-Reply-To: <123020@nixpkgs.nixlore.dev>
References: <123020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123020#issuecomment-841702081
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Leaving stuff broken on Hydra feels a bit wrong, though. It inhibits efforts like ZHF.

Hydra doesn't enable sandboxing. If you want to disable tests please leave a comment that this is a due to sandboxing, so that we can revisit this later.
