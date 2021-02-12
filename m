From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.49.0 -> 1.50.0
Date: Fri, 12 Feb 2021 10:58:12 +0000
Message-ID: <112792.c778126365@nixpkgs.nixlore.dev>
In-Reply-To: <112792@nixpkgs.nixlore.dev>
References: <112792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112792#issuecomment-778126365
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox no longer builds on this branch:

```
error: failed to parse manifest at `/build/firefox-85.0.1/Cargo.toml`

Caused by:
  dependency (nix) specification is ambiguous. Only one of `branch`, `tag` or `rev` is allowed.
```
