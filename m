From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grpc: does not build on aarch64-linux
Date: Fri, 16 Dec 2022 12:58:04 +0000
Message-ID: <205887.c1354730492@nixpkgs.nixlore.dev>
In-Reply-To: <205887@nixpkgs.nixlore.dev>
References: <205887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205887#issuecomment-1354730492
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uninsane Yeah, I'm not 100% sure what to do. It seems like maybe the compiler version being used for aarch64-linux builds is in play? Looks like gcc 9.5, whereas it's gcc 11 (I think?) for x86_64-linux builds.

I think we'd have to add this hack in for grpc, google-cloud-cpp, and arrow-cpp as well IIUC.
