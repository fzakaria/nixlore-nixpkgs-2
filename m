From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.0 -> 1.6.1
Date: Thu, 01 Dec 2022 14:37:51 +0000
Message-ID: <203918.c1333863779@nixpkgs.nixlore.dev>
In-Reply-To: <203918@nixpkgs.nixlore.dev>
References: <203918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203918#issuecomment-1333863779
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a Git dependency is... trying to install something in an install script? Maybe?

Can you add `--verbose` to `npmFlags` and provide logs, please?
