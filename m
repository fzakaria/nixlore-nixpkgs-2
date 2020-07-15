From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake.setupHook: define shareDocName
Date: Wed, 15 Jul 2020 17:00:01 +0000
Message-ID: <93166.c658883402@nixpkgs.nixlore.dev>
In-Reply-To: <93166@nixpkgs.nixlore.dev>
References: <93166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93166#issuecomment-658883402
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this on a CMake project and it worked to get the project
name:

   cmake --system-information | grep '^CMAKE_PROJECT_NAME:STATIC=' | cut -d = -f 2-

Maybe we can avoid the parser?
