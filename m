From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File roller can't unzip rar files correctly
Date: Tue, 29 Mar 2022 17:40:47 +0000
Message-ID: <166241.c1082184638@nixpkgs.nixlore.dev>
In-Reply-To: <166241@nixpkgs.nixlore.dev>
References: <166241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166241#issuecomment-1082184638
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it a rar or zip?

Also file-roller might have use a different backend depending on what programs are installed (that’s why we are [adding `unzip` to its `PATH`](https://github.com/NixOS/nixpkgs/commit/b209b81d7aeea27db4ee94a7588f4a153e74c949)).
