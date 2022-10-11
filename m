From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Tue, 11 Oct 2022 08:02:22 +0000
Message-ID: <168413.c1274260740@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1274260740
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote it so that you can either autoreconf or `export FILECMD="$( command
command -v file:)"` IIRC. Let me know if that's not the case.

On Thu, May 26, 2022, 1:37 AM Rick van Schijndel ***@***.***>
wrote:

> I'm okay with the workaround for now, autoreconf-ing is probably a pain to
> do for all packages.
>
> In general it's good to have this to improve exotic platform support and
> to have better cross-compilation support from more rare platforms.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1138209967>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AA3ORYQ3UMM2UNKVBL3QS5DVL4L2VANCNFSM5TIUO2GQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
