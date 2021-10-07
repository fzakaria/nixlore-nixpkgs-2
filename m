From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 3.4.8 -> 3.4.9
Date: Thu, 07 Oct 2021 09:27:59 +0000
Message-ID: <140845.c937616666@nixpkgs.nixlore.dev>
In-Reply-To: <140845@nixpkgs.nixlore.dev>
References: <140845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140845#issuecomment-937616666
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of nixpkgs-review
```
12 packages updated:
compactor credslayer haka hfinger ostinato python3.8-pyshark python3.9-pyshark termshark wifite2 wireshark-cli (3.4.8 → 3.4.9) tshark (3.4.8 → 3.4.9) wireshark (3.4.8 → 3.4.9)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-140845/build.nix
note: keeping build directory '/tmp/nix-build-credslayer-0.1.2.drv-0'
error: builder for '/nix/store/vn9rk76ixv3pyc5rin93qkdmmvq1v22c-credslayer-0.1.2.drv' failed with exit code 1;
       last 10 log lines:
       > [HTTP 192.168.0.91:2249 <-> 192.168.0.55:80] [INFO]  administrator::example:0d71c09751b1b96300000000000000000000000000000000:6b9e879e56a6b92d3e68713512e15338863c324538e0a466:CHALLENGE_NOT_FOUND -- {'version': 'NETNTLMv1'}
       > [HTTP 192.168.0.91:2251 <-> 192.168.0.55:80] [INFO]  administrator::example:e9cf127adb77838300000000000000000000000000000000:a99d7a3749b4da5f7f542908a7ee2b51fe82984d30517321:CHALLENGE_NOT_FOUND -- {'version': 'NETNTLMv1'}
       > [HTTP 192.168.0.91:2252 <-> 192.168.0.55:80] [INFO]  administrator::example:52298273c68d1f0f00000000000000000000000000000000:68e33d6fffb9b624c517ff1d113817307ccb7f774f7b1e3d:CHALLENGE_NOT_FOUND -- {'version': 'NETNTLMv1'}
       > [INFO] Processed in 0.327 seconds.
       > [administrator::example:ea46e3a07ea448d200000000000000000000000000000000:4d626ea83a02eee710571a2b84241788bd21e3a66ddbf4a5:CHALLENGE_NOT_FOUND -- {'version': 'NETNTLMv1'}, administrator::example:8455490c3b8baf3f00000000000000000000000000000000:760b835f43a2515acf5d1f02684ea784e638e93bf8c2c3ba:CHALLENGE_NOT_FOUND -- {'version': 'NETNTLMv1'}, administrator::example:b1c652661269a59700000000000000000000000000000000:b9af31faca17af20f7816710ece8e562d82caf19e8861743:CHALLENGE_NOT_FOUND -- {'version': 'NETNTLMv1'}, administrator::example:0d71c09751b1b96300000000000000000000000000000000:6b9e879e56a6b92d3e68713512e15338863c324538e0a466:CHALLENGE_NOT_FOUND -- {'version': 'NETNTLMv1'}, administrator::example:e9cf127adb77838300000000000000000000000000000000:a99d7a3749b4da5f7f542908a7ee2b51fe82984d30517321:CHALLENGE_NOT_FOUND -- {'version': 'NETNTLMv1'}, administrator::example:52298273c68d1f0f00000000000000000000000000000000:68e33d6fffb9b624c517ff1d113817307ccb7f774f7b1e3d:CHALLENGE_NOT_FOUND -- {'version': 'NETNTLMv1'}]
       > =========================== short test summary info ============================
       > FAILED tests/tests.py::ParsersTest::test_http_get_auth - AssertionError: Fals...
       > FAILED tests/tests.py::ParsersTest::test_http_post_auth - AssertionError: Fal...
       > FAILED tests/tests.py::ParsersTest::test_ntlmssp - AssertionError: False is n...
       > ================== 3 failed, 15 passed, 1 deselected in 9.77s ==================
       For full logs, run 'nix log /nix/store/vn9rk76ixv3pyc5rin93qkdmmvq1v22c-credslayer-0.1.2.drv'.
error: 1 dependencies of derivation '/nix/store/s8nrbk2f95b919533fi1vmh0k660nvwl-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/140845

1 package failed to build:
credslayer

10 packages built:
compactor haka hfinger ostinato python38Packages.pyshark python39Packages.pyshark termshark tshark wifite2 wireshark
```
