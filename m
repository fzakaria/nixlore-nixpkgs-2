From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapped babashka caused compatibility issues
Date: Thu, 03 Aug 2023 20:38:56 +0000
Message-ID: <246839.c1664618018@nixpkgs.nixlore.dev>
In-Reply-To: <246839@nixpkgs.nixlore.dev>
References: <246839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246839#issuecomment-1664618018
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best option would be to add `rlwrap` as an option of the wrap,
and set it to false by default.

On Thu, Aug 3, 2023 at 9:21 PM José Luis Lafuente ***@***.***>
wrote:

> IMO it's better to only remove rlwrap, that's the only part causing issues
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/246839#issuecomment-1664598588>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAGOENZGINKQ6LK7UOVLSITXTQB5VANCNFSM6AAAAAA3BXDMFM>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
