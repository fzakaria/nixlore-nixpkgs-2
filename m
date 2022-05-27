From: "danielfigueiredo" <danielfigueiredo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: include autoPatchelfHook only on Linux
Date: Fri, 27 May 2022 13:35:54 +0000
Message-ID: <173376.c1139626559@nixpkgs.nixlore.dev>
In-Reply-To: <173376@nixpkgs.nixlore.dev>
References: <173376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173376#issuecomment-1139626559
X-GitHub-Login: danielfigueiredo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing it! With this PR and this `if` clause https://github.com/NixOS/nixpkgs/commit/dd9d011291d68c03a81e8db3879f0622ba6969fa change, I was able to get android SDK to build fine on aarch64-darwin as well as on x86_64-darwin
