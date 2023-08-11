From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable lxd socket and not service
Date: Fri, 11 Aug 2023 12:36:40 +0000
Message-ID: <207048.c1674702165@nixpkgs.nixlore.dev>
In-Reply-To: <207048@nixpkgs.nixlore.dev>
References: <207048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207048#issuecomment-1674702165
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens it does work but it seems like a ugly hack to me, it would be nice if we separated services and sockets generally speaking, or add the socket option and when enabled it disables the service.

but i guess it also works like that.
