From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build on darwin
Date: Thu, 05 Jan 2023 14:12:48 +0000
Message-ID: <208918.c1372265513@nixpkgs.nixlore.dev>
In-Reply-To: <208918@nixpkgs.nixlore.dev>
References: <208918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208918#issuecomment-1372265513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is a bit ugly and could potentially break something in another corner because we are mixing multiple versions of a compiler. We should avoid this in the future.
