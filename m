From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 18:53:30 +0000
Message-ID: <164712.c1076703958@nixpkgs.nixlore.dev>
In-Reply-To: <164712@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#issuecomment-1076703958
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's add a disable for python3.10 on coqui-trainer with a reference to https://github.com/coqui-ai/Trainer/issues/22.

```
  disabled = pythonAtLeast "3.10"; # https://github.com/coqui-ai/Trainer/issues/22
```

I agree with the remarks made by @samuela, patches need to go, fetchpatch is the way.
