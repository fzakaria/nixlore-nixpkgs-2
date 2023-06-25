From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: 0.4.0 -> 0.5.0
Date: Sun, 25 Jun 2023 11:48:44 +0000
Message-ID: <238773.c1606053876@nixpkgs.nixlore.dev>
In-Reply-To: <238773@nixpkgs.nixlore.dev>
References: <238773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238773#issuecomment-1606053876
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing that DOES seem to work is writing a file that exists in the repository:

```nix
    installShellCompletion --cmd qc \
      --zsh ./misc/completions/zsh/_qc
```
