From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: reduce derivation size and refactor
Date: Wed, 06 Jan 2021 21:09:10 +0000
Message-ID: <108611.c755700153@nixpkgs.nixlore.dev>
In-Reply-To: <108611@nixpkgs.nixlore.dev>
References: <108611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108611#issuecomment-755700153
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in a local repo:

```
❯ /nix/store/750k4z1yj5xsw7ymmwvn7cfjjzkaygzg-flutter-stable-1.22.0/bin/flutter pub get
Downloading package sky_engine...                                   0.6s
Downloading flutter_patched_sdk tools...                            0.7s
Downloading flutter_patched_sdk_product tools...                    0.6s
Downloading linux-x64 tools...                                      1.3s
Downloading linux-x64/font-subset tools...                          0.6s
Running "flutter pub get" in mini-meta-repo...                      5.2s
```
