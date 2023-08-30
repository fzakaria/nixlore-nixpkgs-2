From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo-rs: package and use as replacement for 'sudo'
Date: Wed, 30 Aug 2023 23:18:37 +0000
Message-ID: <252193.c1699976091@nixpkgs.nixlore.dev>
In-Reply-To: <252193@nixpkgs.nixlore.dev>
References: <252193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252193#issuecomment-1699976091
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nyabinary there's already a `package` option in the existing sudo module that we could use to select sudo-rs.
But it's currently not a drop-in replacement and so the module would need some adapting to cater to both sudo and sudo-rs.
