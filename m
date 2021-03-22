From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Mon, 22 Mar 2021 08:21:54 +0000
Message-ID: <105026.c803863455@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-803863455
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pandoc`: well, almost every time this dependency is only about generating docs and easily avoided, so in the most important cases you could just conditionally disable the docs on aarch64-darwin (until pandoc works there).
