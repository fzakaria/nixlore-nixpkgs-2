From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sentry-sdk: 1.25.0 -> 1.25.1
Date: Fri, 16 Jun 2023 09:59:27 +0000
Message-ID: <237299.c1594431548@nixpkgs.nixlore.dev>
In-Reply-To: <237299@nixpkgs.nixlore.dev>
References: <237299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237299#issuecomment-1594431548
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit about commit naming: `python311Packages.wandb` doesn't really evaluate
```
error: tensorboard-2.11.0 not supported for interpreter python3.11
```

I at least took the update to `staging-next` branch now, as it wouldn't even build without it due to updated python311.
