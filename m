From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: fix build on darwin
Date: Tue, 09 Nov 2021 15:40:45 +0000
Message-ID: <145193.c964270949@nixpkgs.nixlore.dev>
In-Reply-To: <145193@nixpkgs.nixlore.dev>
References: <145193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145193#issuecomment-964270949
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice Feel free to revert the patch. I will try later dropping the `ABCMKARGS` part of the patch to confirm it doesn't do anything, probably it is changing `CXX` which is sufficient then to make it build under clang.
