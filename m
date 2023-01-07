From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 3.1 is EOL
Date: Sat, 07 Jan 2023 00:22:04 +0000
Message-ID: <202572.c1374300793@nixpkgs.nixlore.dev>
In-Reply-To: <202572@nixpkgs.nixlore.dev>
References: <202572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202572#issuecomment-1374300793
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is something we can solve temporarily by using `dotnet sln remove` in `prePatch` or `postPatch`, isn't it?

Yeah. I was hoping for an upstream fix, but we can patch in the meantime.
