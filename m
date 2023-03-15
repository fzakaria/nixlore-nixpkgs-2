From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torch: passthru cudaCapabilities only when cudaSupport is true
Date: Wed, 15 Mar 2023 17:18:16 +0000
Message-ID: <220609.c1470439102@nixpkgs.nixlore.dev>
In-Reply-To: <220609@nixpkgs.nixlore.dev>
References: <220609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220609#issuecomment-1470439102
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. However, I kind of feel like we should be replacing torch.gpuTargetString with lib.warn "Use torch.cudaCapabilities instead" or something, because the attribute has been there for a while and people might use it out-tree as well

@SomeoneSerge would you be ok with us leaving this for a future PR?
