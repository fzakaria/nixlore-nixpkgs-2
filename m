From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teach buildLinux some version magic
Date: Mon, 01 Nov 2021 10:55:38 +0000
Message-ID: <144097.c956130821@nixpkgs.nixlore.dev>
In-Reply-To: <144097@nixpkgs.nixlore.dev>
References: <144097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144097#issuecomment-956130821
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurred to me that another direction would be to pass structured version information (major, minor, patch, postfix) to buildLinux and then assemble the version there.
