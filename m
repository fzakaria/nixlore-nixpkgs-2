From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.2.1 -> 1.2.2
Date: Sun, 01 Oct 2023 09:58:06 +0000
Message-ID: <258263.c1742027520@nixpkgs.nixlore.dev>
In-Reply-To: <258263@nixpkgs.nixlore.dev>
References: <258263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258263#issuecomment-1742027520
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails `mesa` build for some unexpected newline:

```
panicked at 'Unable to generate bindings: ClangDiagnostic("error: unknown argument: '-mtls-dialect=gnu2'\n")', main.rs:52:36
```

Switching to draft.
