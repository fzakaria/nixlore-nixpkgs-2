From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: Use go 1.17
Date: Wed, 04 May 2022 19:03:53 +0000
Message-ID: <158207.c1117703214@nixpkgs.nixlore.dev>
In-Reply-To: <158207@nixpkgs.nixlore.dev>
References: <158207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158207#issuecomment-1117703214
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

victoriametrics, or at least the version (1.59.0) we currently have in nixpkgs, is known to use a lot of file descriptors when merging data; the systemd unit sets `LimitNOFILE = 1048576;`
