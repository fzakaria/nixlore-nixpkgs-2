From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torch: passthru cudaCapabilities only when cudaSupport is true
Date: Tue, 14 Mar 2023 06:46:16 +0000
Message-ID: <220609.c1467460802@nixpkgs.nixlore.dev>
In-Reply-To: <220609@nixpkgs.nixlore.dev>
References: <220609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220609#issuecomment-1467460802
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. However, I kind of feel like we should be replacing `torch.gpuTargetString` with `lib.warn "Use torch.cudaCapabilities instead"` or something, because the attribute has been there for a while and people might use it out-tree as well
