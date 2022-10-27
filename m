From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to update modified time on files in docker image
Date: Thu, 27 Oct 2022 17:04:16 +0000
Message-ID: <196804.c1293821073@nixpkgs.nixlore.dev>
In-Reply-To: <196804@nixpkgs.nixlore.dev>
References: <196804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196804#issuecomment-1293821073
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I set the modified date on the files in that case? Glad to read docs
or look at an example! Thank you!

On Thu, Oct 27, 2022 at 07:41 Jamie Greeff ***@***.***> wrote:

> You can just patch build-support/docker/default.nix to remove all
> occurrences of --mtime="@$SOURCE_DATE_EPOCH" and then it works fine.
>
> I have the same issue where I want to serve static assets and the modified
> date/time is needed like you said, this fixes it for me.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/196804#issuecomment-1293631007>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAESAJ7XCJQLOT3W2L3LUDWFKIDPANCNFSM6AAAAAARJOW2KI>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>
