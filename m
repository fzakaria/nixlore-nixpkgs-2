From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbqn, dbqn-native: unstable-2021-10-08 -> 0.2.1
Date: Wed, 08 Dec 2021 13:11:49 +0000
Message-ID: <149442.rc764851582@nixpkgs.nixlore.dev>
In-Reply-To: <149442.patch.a5412446965b@nixpkgs.nixlore.dev>
References: <149442@nixpkgs.nixlore.dev> <149442.patch.a5412446965b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149442#discussion_r764851582
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix b/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix
> @@ -8,13 +8,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "dzaima";
>      repo = "BQN";
> -    rev = "0001109a1c5a420421b368c79d34b1e93bfe606e";
> -    hash = "sha256-riHHclTLkrVbtzmcz9ungAIc7kaoFHS77+SNatsfNhc=";
> +    rev = "v0.2.1";
> +    sha256 = "1kxzxz2hrd1871281s4rsi569qk314aqfmng9pkqn8gv9nqhmph0";

```suggestion
    rev = "v${version}";
    hash = "sha256-AN4KsU37IYvnTc9WhxUJY+JkStSZ6IBEOCi0DMXvv88=";
```
