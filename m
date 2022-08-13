From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyqt5 build on darwin-aarch64
Date: Sat, 13 Aug 2022 20:44:48 +0000
Message-ID: <186489.c1214220178@nixpkgs.nixlore.dev>
In-Reply-To: <186489@nixpkgs.nixlore.dev>
References: <186489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186489#issuecomment-1214220178
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess pyqt 5.15 does not know about arm64. At the same time we don't usually build fat binaries in nixpkgs. A workaround in this case would be to rename the wheel to have an acceptable suffix.
