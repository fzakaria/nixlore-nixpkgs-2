From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Wed, 20 Mar 2024 21:23:17 +0000
Message-ID: <141803.c2010664201@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-2010664201
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you provide some context as to why?

My naive assumption was that we'd have a new path but:

- have both new and legacy path added to rpath via the hook; new path preferred
- provide a legacy symlink pointing at the new path in NixOS

which would be quite trivial.
