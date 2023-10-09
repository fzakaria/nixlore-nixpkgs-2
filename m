From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Mon, 09 Oct 2023 20:55:08 +0000
Message-ID: <258328.c1753843467@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1753843467
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah... that's a mistake on my part!
Power's out at the moment so can't do anything right now, will fix it when
it's back on.
Edit: It came back on right as I hit 'send' LOL.

On Mon, Oct 9, 2023, 3:20 PM Bernardo Meurer ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In nixos/doc/manual/configuration/gpu-accel.chapter.md
> <https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1350757442>:
>
> > @@ -26,7 +26,7 @@ directory which is scanned by the ICL loader for ICD files. For example:
>
>  ```ShellSession
>  $ export \
> -  OCL_ICD_VENDORS=`nix-build '<nixpkgs>' --no-out-link -A rocm-opencl-icd`/etc/OpenCL/vendors/
> +  OCL_ICD_VENDORS=`nix-build '<nixpkgs>' --no-out-link -A clr.icd`/etc/OpenCL/vendors/
>
> @Madouura <https://github.com/Madouura> I may be misunderstanding, but I
> think they were asking why this is clr.icd and not rocmPackages.clr.icd?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1350757442>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AWNC7IRQ6ADEXO37ZQJ3CNDX6RMCJAVCNFSM6AAAAAA5OAY6MCVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTMNRVGIYDONJTGI>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
