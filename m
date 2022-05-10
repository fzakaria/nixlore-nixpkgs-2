From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepad-next: init at 0.5.1
Date: Tue, 10 May 2022 15:28:56 +0000
Message-ID: <169039.c1122546116@nixpkgs.nixlore.dev>
In-Reply-To: <169039@nixpkgs.nixlore.dev>
References: <169039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169039#issuecomment-1122546116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some people prefer native packages over flatpak for various reasons (simplicity of native packaging, (especially space) overhead of Flatpak, current inability to install software declaratively on Flatpak, trivial local patching…).

But if CMake port is planned, it makes sense to wait for it since it is much easier to achieve unbundling – CMake’s [`find_package`](https://cmake.org/cmake/help/latest/command/find_package.html) function is pretty good.
