From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: add missing python library
Date: Fri, 20 Jan 2023 23:01:56 +0000
Message-ID: <210705.c1399051127@nixpkgs.nixlore.dev>
In-Reply-To: <210705@nixpkgs.nixlore.dev>
References: <210705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210705#issuecomment-1399051127
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out SSL is enabled by default and it waits for a key to be configured. Disabled that and it starts right up.
