From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvarlink: init at 22
Date: Sat, 31 Jul 2021 15:20:51 +0000
Message-ID: <131955.c890363835@nixpkgs.nixlore.dev>
In-Reply-To: <131955@nixpkgs.nixlore.dev>
References: <131955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131955#issuecomment-890363835
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the test: How would anything know what binary to execute to do the version check?

https://github.com/ryantm/nixpkgs-update/blob/6bf8249627dea7c0dc4a6127e0fea5e553866374/src/Check.hs#L101 tests at least the binaries in /bin

> The update via repology metainformation only works if other repos package the update first. Are you aware of any "Best Practices" around update script usage?

i asked ryantm
![screenshot_2021-07-31_18-14-55_653906170](https://user-images.githubusercontent.com/56650223/127744513-7dc9238d-308a-4dc8-840f-5a09a0341cb1.png)
