From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rmview: init at 2.1
Date: Mon, 18 Jan 2021 14:46:56 +0000
Message-ID: <108798.c762295558@nixpkgs.nixlore.dev>
In-Reply-To: <108798@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798#issuecomment-762295558
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok it's definitely due to sandbox being enabled by `nix-review`.

```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/siraben/.cache/nixpkgs-review/pr-108798-1/build.nix
```
