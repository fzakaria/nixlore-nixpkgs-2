From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanup kernel options
Date: Fri, 27 Jan 2023 10:06:55 +0000
Message-ID: <141505.c1406284598@nixpkgs.nixlore.dev>
In-Reply-To: <141505@nixpkgs.nixlore.dev>
References: <141505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141505#issuecomment-1406284598
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh could you rebase, remove special handling for kernels <4.14 and use the `option` function rather than declaring the tristates manually?
