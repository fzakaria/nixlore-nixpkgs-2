From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: 6.2.0 -> 6.3.0
Date: Thu, 26 Jan 2023 09:19:24 +0000
Message-ID: <212736.c1404733103@nixpkgs.nixlore.dev>
In-Reply-To: <212736@nixpkgs.nixlore.dev>
References: <212736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212736#issuecomment-1404733103
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@urandom2 Because now the default.nix contains both releases in one file and the source in a generic.nix I think @r-ryantm is no longer able to automatically update signal-desktop. I would appreciate a different file structure (i.e. multiple files) or otherwise recommend to revert to only have a single release in the repository as fast updates for signal are more important in my opinion than having beta releases.
