From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake.setupHook: define shareDocName
Date: Thu, 16 Jul 2020 02:41:11 +0000
Message-ID: <93166.c659122832@nixpkgs.nixlore.dev>
In-Reply-To: <93166@nixpkgs.nixlore.dev>
References: <93166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93166#issuecomment-659122832
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, `--system-information` seems to work in the build directory after CMake is configured. We could do that but we would need to configure CMake twice.
