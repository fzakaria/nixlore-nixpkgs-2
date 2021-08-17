From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Tue, 17 Aug 2021 20:47:18 +0000
Message-ID: <125992.rc690710873@nixpkgs.nixlore.dev>
In-Reply-To: <125992.patch.db614e11d672@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev> <125992.patch.db614e11d672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#discussion_r690710873
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -978,6 +977,37 @@ def subtest(name: str) -> Iterator[None]:
> [...]
> +
> +def test_symbols() -> Dict[str, Any]:
> +
> +    general_symbols = _test_symbols()
> +
> +    machine_symbols = {m.name: machines[idx] for idx, m in enumerate(machines)}
> +    print(
> +        "Available Symbols:\n    "

```suggestion
        "available Symbols:\n    "
``` because other messages start by a lower case character.
