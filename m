From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ferdium: add aarch64-linux
Date: Sat, 14 Oct 2023 12:09:39 +0000
Message-ID: <260279.c1762855102@nixpkgs.nixlore.dev>
In-Reply-To: <260279@nixpkgs.nixlore.dev>
References: <260279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260279#issuecomment-1762855102
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does, but it only updates the hash for  x86_64-linux. I suppose running it on aarch64-linux would update the other hash.

Seems like lidarr solves it with a [custom update script](https://github.com/NixOS/nixpkgs/blob/952869b980485e5d491eafb33516f5bd911fcd53/pkgs/servers/lidarr/update.sh).
