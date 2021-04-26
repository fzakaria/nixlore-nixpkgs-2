From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix grab-site and python3Packages.lmdb
Date: Mon, 26 Apr 2021 22:23:39 +0000
Message-ID: <120785.c827181606@nixpkgs.nixlore.dev>
In-Reply-To: <120785@nixpkgs.nixlore.dev>
References: <120785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120785#issuecomment-827181606
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Apr 26, 2021 at 07:57:58PM +0000, Ivan Kozik wrote:
>This makes no sense and yet was added in 65eccfad5d32328d12cf8b42d02560905a8c9bae
>
>This was breaking the build of python3Packages.lmdb because ludios_wpull does not
>build on 3.8, only 3.7
>-  propogatedBuildInputs = [ ludios_wpull ];
>-

weird, good catch. ACK.
