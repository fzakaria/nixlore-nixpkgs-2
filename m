From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Sun, 07 Aug 2022 16:16:30 +0000
Message-ID: <185327.c1207440179@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#issuecomment-1207440179
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm it happens here. Looks like `dotnet tool restore` wants access to the Internet during the build?
