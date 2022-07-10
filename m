From: "Dines97" <Dines97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: python310Packages.langcodes: "ModuleNotFoundError: No module named 'language_data'"
Date: Sun, 10 Jul 2022 14:08:07 +0000
Message-ID: <180712.c1179736000@nixpkgs.nixlore.dev>
In-Reply-To: <180712@nixpkgs.nixlore.dev>
References: <180712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180712#issuecomment-1179736000
X-GitHub-Login: Dines97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that I can share even more information. Full error text:
```
➜  demo python main.py
en-US

Looking up language names now requires the `language_data` package.

Install it with:
    pip install language_data
Or as an optional feature of langcodes:
    pip install langcodes[data]

Traceback (most recent call last):
  File "/home/denis/demo/main.py", line 5, in <module>
    print(language.territory_name())
  File "/nix/store/rbsjwvm1608sb0s29sxxz7fizagkmwrc-python3-3.10.4-env/lib/python3.10/site-packages/langcodes/__init__.py", line 1094, in territory_name
    return self._get_name('territory', language, max_distance)
  File "/nix/store/rbsjwvm1608sb0s29sxxz7fizagkmwrc-python3-3.10.4-env/lib/python3.10/site-packages/langcodes/__init__.py", line 853, in _get_name
    from language_data.names import code_to_names
ModuleNotFoundError: No module named 'language_data'
```
