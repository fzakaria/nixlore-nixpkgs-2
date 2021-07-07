From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.b2sdk: 1.9.0 -> 1.11.0
Date: Wed, 07 Jul 2021 17:04:16 +0000
Message-ID: <129550.r701249900@nixpkgs.nixlore.dev>
In-Reply-To: <129550@nixpkgs.nixlore.dev>
References: <129550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129550#pullrequestreview-701249900
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting new failure in `backblaze-b2`

```
test/unit/test_console_tool.py:466:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
test/unit/test_console_tool.py:2083: in _run_command
    self.assertEqual(expected_stdout, actual_stdout, 'stdout')
E   AssertionError: 'abc123\n' != ''
E   - abc123
E    : stdout
```
