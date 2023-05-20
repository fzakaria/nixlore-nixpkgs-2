From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Sat, 20 May 2023 00:48:06 +0000
Message-ID: <207039.c1555401619@nixpkgs.nixlore.dev>
In-Reply-To: <207039@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#issuecomment-1555401619
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I will investigate this further. I remember that some of the stuff
seemed already broken on master but I may have done mistakes. Thank you for
the heads-up!

Le ven. 19 mai 2023 à 23:45, Alyssa Ross ***@***.***> a
écrit :

> This PR broke nixosTests.kexec. It seems like the final Hydra eval had
> that test as broken, so maybe it's worth a look to see if any other tests
> were found to be broken during that eval and overlooked?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/207039#issuecomment-1555289200>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRE4RFCHNMRJXUHLYU3XG7SZBANCNFSM6AAAAAATE4LUVY>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>
