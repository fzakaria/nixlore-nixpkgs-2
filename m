From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_systemd:_allow_custom_unit_folders_to_be_config?= =?utf-8?q?ured_with_SYSTEMD=5FUNIT=E2=80=A6?=
Date: Mon, 22 Mar 2021 20:37:29 +0000
Message-ID: <116455.c804377326@nixpkgs.nixlore.dev>
In-Reply-To: <116455@nixpkgs.nixlore.dev>
References: <116455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116455#issuecomment-804377326
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome. Lgtm then!

On Mon, 22 Mar 2021, 20:44 Sander van der Burg, ***@***.***>
wrote:

> @arianvp <https://github.com/arianvp> I just did some more tests and it
> turns out that you were right -- it seems that it works without the
> presence of that directory. Maybe I couldn't catch this properly in my
> manual test.
>
> I have just removed the code from the stage-2-init.sh script and adjusted
> the test case to create the directory after the system was started. It
> still works.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/116455#issuecomment-804345158>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNI5MQODQA3IECCB3WMDTE6M23ANCNFSM4ZHDGPAQ>
> .
>
