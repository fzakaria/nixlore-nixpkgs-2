From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.1.3 -> 1.1.5
Date: Sun, 12 Feb 2023 06:31:15 +0000
Message-ID: <215690.c1426954601@nixpkgs.nixlore.dev>
In-Reply-To: <215690@nixpkgs.nixlore.dev>
References: <215690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215690#issuecomment-1426954601
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got

```
checking: unprivileged user namespaces... disabled. Run mconfig with either --with-suid or --without-suid option
```

on NixOnDroid.

This is unrelated to the update, and I'll have to correct the configure options in another commit.

I haven't tested it on my laptop yet, but the update seems good to go.
