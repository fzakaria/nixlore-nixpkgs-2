From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] rustc: 1.57.0 -> 1.58.0
Date: Fri, 14 Jan 2022 00:19:30 +0000
Message-ID: <154935.c1012635869@nixpkgs.nixlore.dev>
In-Reply-To: <154935@nixpkgs.nixlore.dev>
References: <154935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154935#issuecomment-1012635869
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really sure why we have `rust_M_N` exposed in all-packages. If anyone were to consume those, they would just break when they get updated.
