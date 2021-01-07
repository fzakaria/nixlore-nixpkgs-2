From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Thu, 07 Jan 2021 05:27:30 +0000
Message-ID: <108602.c755893341@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-755893341
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt https://github.com/zigpy/zigpy-znp/commit/628d4a4235e9375b12221a6ef416ae11e367e527
I can't figure out how to make pytest skip that test though.
I tried either of
```nix
pytestFlags = [
  "--deselect=tests/application/test_requests.py::test_force_remove"
  "-k 'not test_force_remove'"
];
```
