From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Sat, 13 Mar 2021 11:57:38 +0000
Message-ID: <107836.c798241510@nixpkgs.nixlore.dev>
In-Reply-To: <107836@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#issuecomment-798241510
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work for me:
```
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"/nix/store/l3ivd5jwgvvnphbcqbgv4m3qxy4s6mqb-pure-maps-2.6.0/share/pure-maps/poor/__init__.py\", line 42, in <module>\n    from poor import util\n\n  File \"/nix/store/l3ivd5jwgvvnphbcqbgv4m3qxy4s6mqb-pure-maps-2.6.0/share/pure-maps/poor/util.py\", line 24, in <module>\n    import gpxpy.parser\n\nModuleNotFoundError: No module named 'gpxpy'\n"
qml: Error: Cannot import module: poor (Traceback (most recent call last):

  File "/nix/store/l3ivd5jwgvvnphbcqbgv4m3qxy4s6mqb-pure-maps-2.6.0/share/pure-maps/poor/__init__.py", line 42, in <module>
    from poor import util

  File "/nix/store/l3ivd5jwgvvnphbcqbgv4m3qxy4s6mqb-pure-maps-2.6.0/share/pure-maps/poor/util.py", line 24, in <module>
    import gpxpy.parser

ModuleNotFoundError: No module named 'gpxpy'
)
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError: name 'poor' is not defined\n"
qml: Error: Function not found: 'poor.main' (Traceback (most recent call last):

  File "<string>", line 1, in <module>

NameError: name 'poor' is not defined
)
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError: name 'poor' is not defined\n"
qml: Error: Function not found: 'poor.conf.get_all' (Traceback (most recent call last):

  File "<string>", line 1, in <module>

NameError: name 'poor' is not defined
)
file:///nix/store/l3ivd5jwgvvnphbcqbgv4m3qxy4s6mqb-pure-maps-2.6.0/share/pure-maps/qml/Config.qml:171: TypeError: Cannot read property 'auto_complete_geo' of undefined
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError: name 'poor' is not defined\n"
qml: Error: Function not found: 'poor.conf.get_all' (Traceback (most recent call last):

  File "<string>", line 1, in <module>

NameError: name 'poor' is not defined
)
```
