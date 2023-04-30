From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] or-tools, protobuf: remove dev output
Date: Sun, 30 Apr 2023 16:59:27 +0000
Message-ID: <229148.c1529078558@nixpkgs.nixlore.dev>
In-Reply-To: <229148@nixpkgs.nixlore.dev>
References: <229148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229148#issuecomment-1529078558
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to revert d5edd07a01397450e9faebf6a68adb01330364fa as well. I talked to @FRidh, and he said for buildPython* we simply don't separate dev outputs, because it breaks propagation, which is crucial for python dependencies.
