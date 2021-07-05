From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.1 -> 1.12.2
Date: Mon, 05 Jul 2021 09:36:01 +0000
Message-ID: <129094.c873965060@nixpkgs.nixlore.dev>
In-Reply-To: <129094@nixpkgs.nixlore.dev>
References: <129094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129094#issuecomment-873965060
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it apparently breaks Pleroma. See https://logs.nix.ci/?attempt_id=89287513-894e-4f0f-b7d1-1f63524bc2f6&key=nixos%2Fnixpkgs.129094

```
Compilation failed due to warnings while using the --warnings-as-errors option
```

We seem to have a fair share of warning escalated to errors through `--warning-as-errors`.
