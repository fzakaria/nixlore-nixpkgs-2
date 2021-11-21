From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtmidi: 4.0.0 -> 5.0.0
Date: Sun, 21 Nov 2021 23:36:03 +0000
Message-ID: <146864.c974920501@nixpkgs.nixlore.dev>
In-Reply-To: <146864@nixpkgs.nixlore.dev>
References: <146864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146864#issuecomment-974920501
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Patching `pthread_yield` to `pthread_yield_np` on Darwin fixes compilation problem number 1 and looks like it should work on paper, cannot test as I don't have JACK configured on a macOS system.
- Fixed aarch64-darwin error by improving the problematic preprocessor check.
