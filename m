From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine64: improve Darwin support
Date: Fri, 22 Apr 2022 13:32:59 +0000
Message-ID: <160256.c1106521081@nixpkgs.nixlore.dev>
In-Reply-To: <160256@nixpkgs.nixlore.dev>
References: <160256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160256#issuecomment-1106521081
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.hydraPlaftorms` does not exclude transitively, contrary to `meta.platforms`.  It sounds counter-intuitive, but it's just implemented in a very different way.
