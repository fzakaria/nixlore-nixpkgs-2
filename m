From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace PolyMC with successor
Date: Wed, 19 Oct 2022 13:51:27 +0000
Message-ID: <196480.c1284051943@nixpkgs.nixlore.dev>
In-Reply-To: <196480@nixpkgs.nixlore.dev>
References: <196480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196480#issuecomment-1284051943
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To slightly elaborate, my understanding (which shouldn't be taken as fact)
was that the MultiMC developers were against the Nixpkgs package using
their branding, but weren't as against it as for other distros since it was
at the time non-trivial to build MultiMC without branding and official
binaries wouldn't easily run on NixOS.

On Wed, Oct 19, 2022, 9:47 AM leo60228 ***@***.***> wrote:

> Nixpkgs was in a weird situation with the `multimc` package when it
> existed. It might be reasonable to have a `devlauncher` package along with
> a `multimc-bin` package? I have a binary MultiMC package in my dotfiles
> based on someone else's.
>
> On Wed, Oct 19, 2022, 9:19 AM 2xsaiko ***@***.***> wrote:
>
>> Even as such, simply removing PolyMC rather than replacing it is better.
>>
>> I don't see how that is better in any way. Then there's no alternative at
>> all in nixpkgs, since MultiMC also isn't packaged (I assume for good reason
>> due to its distribution policy). And that alternative definitely exists.
>>
>> —
>> Reply to this email directly, view it on GitHub
>> <https://github.com/NixOS/nixpkgs/issues/196480#issuecomment-1284001540>,
>> or unsubscribe
>> <https://github.com/notifications/unsubscribe-auth/AB7X32PMLK4D2XVKJSQBUL3WD7YMLANCNFSM6AAAAAARHP3TKM>
>> .
>> You are receiving this because you are subscribed to this thread.Message
>> ID: ***@***.***>
>>
>
