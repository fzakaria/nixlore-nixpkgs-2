From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.IOAsync: 0.77 -> 0.78
Date: Fri, 22 Jan 2021 07:11:06 +0000
Message-ID: <110440.c765185682@nixpkgs.nixlore.dev>
In-Reply-To: <110440@nixpkgs.nixlore.dev>
References: <110440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110440#issuecomment-765185682
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a sidenote, it would be great to avoid `doCheck=false;` if possible, as this can hide problems during mass updates etc. Even just a `use_ok()` is better than nothing :)
