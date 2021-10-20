From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: fix cross compilation
Date: Wed, 20 Oct 2021 22:28:47 +0000
Message-ID: <135447.c948084908@nixpkgs.nixlore.dev>
In-Reply-To: <135447@nixpkgs.nixlore.dev>
References: <135447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135447#issuecomment-948084908
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've opened a tree-wide PR (https://github.com/NixOS/nixpkgs/pull/142301), and also discovered an issue with how I did this PR
This derivation should list cffi in both native and the normal propagated to not have `import` errors after the build on the target platform 
(EDIT: i just tested it and it doesn't seem to happen with pynacl 🤔)
