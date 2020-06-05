From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustracer: fails on nixos-unstable
Date: Fri, 05 Jun 2020 17:13:00 +0000
Message-ID: <89481.c639641022@nixpkgs.nixlore.dev>
In-Reply-To: <89481@nixpkgs.nixlore.dev>
References: <89481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89481#issuecomment-639641022
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luc65r AFAICS the only issue is `master` (and the corresponding `nixos-unstable`-channel), right?

On `release-20.03` (fdfd5ab0544) `rustracer` is building perfectly fine for me:

```
→ nix-build -A rustracer
/nix/store/zrwsqmn95x15d5jvz091mxa2kyx9msdc-racer-2.1.30
```
