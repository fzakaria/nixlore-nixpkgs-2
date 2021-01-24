From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc-tools: init at 1.10.0
Date: Sun, 24 Jan 2021 05:12:11 +0000
Message-ID: <110659.c766292977@nixpkgs.nixlore.dev>
In-Reply-To: <110659@nixpkgs.nixlore.dev>
References: <110659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110659#issuecomment-766292977
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cool thing about this package is that this scales with all the other possible GRPC tools that may come out that uses the same repository of `grpc-node`.

Note that we cannot compile with the protobuf that's already inside nixpkgs, it has to use the protobuf that's pinned in the repository due to version compatibility constraints.
