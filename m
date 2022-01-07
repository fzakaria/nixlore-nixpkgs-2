From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: init at 3.5.1
Date: Fri, 07 Jan 2022 02:12:57 +0000
Message-ID: <153788.c1007084099@nixpkgs.nixlore.dev>
In-Reply-To: <153788@nixpkgs.nixlore.dev>
References: <153788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153788#issuecomment-1007084099
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we aren't using the upstream build script we may need to handle things like `CGO`, `ldflags` and so forth ourselves.
