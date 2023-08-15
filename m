From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-08-11
Date: Tue, 15 Aug 2023 18:34:15 +0000
Message-ID: <248496.c1679412171@nixpkgs.nixlore.dev>
In-Reply-To: <248496@nixpkgs.nixlore.dev>
References: <248496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248496#issuecomment-1679412171
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > arrow-cpp remains broken on *-darwin
>
> arrow-cpp should be also fixed by https://github.com/NixOS/nixpkgs/pull/249249

I'm not sure, the log hints that Arrow's cmake scaffold runs into conflicts because it finds protobuf once in module mode and then later transitively through config mode. I expect it to fail on linux as well.
