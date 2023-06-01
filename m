From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.39 -> 3.1.40
Date: Thu, 01 Jun 2023 01:28:24 +0000
Message-ID: <235216.c1571190050@nixpkgs.nixlore.dev>
In-Reply-To: <235216@nixpkgs.nixlore.dev>
References: <235216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235216#issuecomment-1571190050
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out trying to rebuild other packages on top of 3.1.39 actually requires the LLVM backports. Updated this to address that issue accordingly, though the backport is now dependent on #235219.
