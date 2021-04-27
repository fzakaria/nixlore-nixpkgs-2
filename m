From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottom-rs: init at unstable-2021-04-27
Date: Tue, 27 Apr 2021 21:56:51 +0000
Message-ID: <120937.c827963063@nixpkgs.nixlore.dev>
In-Reply-To: <120937@nixpkgs.nixlore.dev>
References: <120937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120937#issuecomment-827963063
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bottom-rs-unstable-2021-04-27-vendor.tar.gz` seems to produce results with different checksums on the same exact commit, differing from run to run. Unsure why this would occur, but the package seems to be undeterministic. 

After running `diff` on 2 extracted vendor archives with different checksums, there seems to be nothing outputted? Unsure what the issue is here.
