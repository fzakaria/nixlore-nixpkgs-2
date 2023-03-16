From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate `torch.gpuTargetString` instead of removing outright
Date: Thu, 16 Mar 2023 00:31:19 +0000
Message-ID: <221399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221399
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. However, I kind of feel like we should be replacing `torch.gpuTargetString` with `lib.warn "Use torch.cudaCapabilities instead"` or something, because the attribute has been there for a while and people might use it out-tree as well

_Originally posted by @SomeoneSerge in https://github.com/NixOS/nixpkgs/issues/220609#issuecomment-1467460802_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221399
