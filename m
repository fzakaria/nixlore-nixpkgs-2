From: "codingkoi" <codingkoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03: `nixos-rebuild --upgrade`failing due to fontforge-20200314 build failure
Date: Sun, 04 Oct 2020 18:13:31 +0000
Message-ID: <98475.c703294052@nixpkgs.nixlore.dev>
In-Reply-To: <98475@nixpkgs.nixlore.dev>
References: <98475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98475#issuecomment-703294052
X-GitHub-Login: codingkoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, taking monoid out seems to have fixed it.

On Sun, Oct 4, 2020 at 09:34 Justin Humm <notifications@github.com> wrote:

>
>
> @DiegoAlbertoTorres <https://github.com/DiegoAlbertoTorres> Thanks, I
> opened some PRs to fix monoid on nixos-20.03, nixos-20.09 and
> nixos-unstable.
>
>
> @codingkoi <https://github.com/codingkoi> Any chance that you were also
> affected by the monoid package? I think it's likely and if its the case
> we could close this issue.
>
>
>
>
> —
> You are receiving this because you were mentioned.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/98475#issuecomment-703264532>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAHCJWUQHA6I6F2U6HDNPTSJCBWFANCNFSM4RV45A6A>
> .
>
>
>
