From: "reinux" <reinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot execute dotnet generated binary files on NixOS
Date: Fri, 05 Jun 2026 11:48:51 +0000
Message-ID: <166467.c4631284273@nixpkgs.nixlore.dev>
In-Reply-To: <166467@nixpkgs.nixlore.dev>
References: <166467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166467#issuecomment-4631284273
X-GitHub-Login: reinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured it out: DOTNET_ROOT needs to be `${pkgs.dotnet-sdk_10}/share/dotnet`, not dotnet-runtime. Seems like things got rearranged again.
