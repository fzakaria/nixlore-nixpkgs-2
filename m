From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: expose wine64Packages
Date: Tue, 28 Sep 2021 07:10:47 +0000
Message-ID: <139656.c928918312@nixpkgs.nixlore.dev>
In-Reply-To: <139656@nixpkgs.nixlore.dev>
References: <139656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139656#issuecomment-928918312
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we need three versions of WINE: 32b-only, 64b-only and both (WoW).

If you only run 64b apps, pulling in the 32b env would double the closure size unnecessarily.
