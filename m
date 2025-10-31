From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Package ... is marked as insecure" messages could be more actionable
Date: Fri, 31 Oct 2025 22:19:38 +0000
Message-ID: <209804.c3475060784@nixpkgs.nixlore.dev>
In-Reply-To: <209804@nixpkgs.nixlore.dev>
References: <209804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209804#issuecomment-3475060784
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround is

```sh
nixos-rebuild build --show-trace |& grep 'while evaluating derivation'
```
