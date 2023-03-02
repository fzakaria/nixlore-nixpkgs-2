From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [staging] Fix regression 218011, output named `var`
Date: Thu, 02 Mar 2023 12:50:25 +0000
Message-ID: <218407.c1451818606@nixpkgs.nixlore.dev>
In-Reply-To: <218407@nixpkgs.nixlore.dev>
References: <218407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218407#issuecomment-1451818606
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't push directly to your branch
please apply these 2 patches (had to change them to .txt because github doesn't support .patch attachments?? so you'll have to change them to .patch and then apply them with `git am`) 

[0001-tests.stdenv.outputs-no-out-cause-less-rebuilds.txt](https://github.com/NixOS/nixpkgs/files/10871484/0001-tests.stdenv.outputs-no-out-cause-less-rebuilds.txt)
[0002-tests.stdenv.outputs-no-out-update-expectedMsg.txt](https://github.com/NixOS/nixpkgs/files/10871482/0002-tests.stdenv.outputs-no-out-update-expectedMsg.txt)
