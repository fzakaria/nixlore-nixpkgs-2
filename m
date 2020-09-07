From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_netpbm:_10.89.1_=E2=86=92_10.91.2?=
Date: Mon, 07 Sep 2020 09:51:26 +0000
Message-ID: <97045.c688211115@nixpkgs.nixlore.dev>
In-Reply-To: <97045@nixpkgs.nixlore.dev>
References: <97045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97045#issuecomment-688211115
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is expected. The operation should be idempotent.

We need to convine wrapProgram to use the correct shebang from the
start.

On Mon, 7 Sep, 2020 at 02:39, Christian Kampka
<notifications@github.com> wrote:
>> Weird. I would expect the patchShebangsAuto hook to do the right
>> thing wrt cross compilation. OR is the wrapProgram causing the issue?
>>
> It looks like patchShebang does the wrong thing here as the bash
> reference is already a reference to the Nix store.
>  This would probably be worth fixing at that level.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
