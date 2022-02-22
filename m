From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: codelldb inside of vscode-lldb extension doesn't work
Date: Tue, 22 Feb 2022 20:37:19 +0000
Message-ID: <160874.c1048191034@nixpkgs.nixlore.dev>
In-Reply-To: <160874@nixpkgs.nixlore.dev>
References: <160874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160874#issuecomment-1048191034
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, that would be because the adapter is patched-inline in the extension process and the unwrapped, useless, adapter is passed thru instead.
