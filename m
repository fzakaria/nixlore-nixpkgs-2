From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Tue, 15 Dec 2020 10:26:23 +0000
Message-ID: <106638.c745197322@nixpkgs.nixlore.dev>
In-Reply-To: <106638@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#issuecomment-745197322
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is, users should not have to manually change back their configuration.
I’d also expect the `-bin` version to be outdated rather quickly if the
source version works.

On Tue, Dec 15, 2020 at 11:25 AM Philip Patsch <philip.patsch@tweag.io>
wrote:

> I would like us to replace the `-bin` with the source build once the
> source build catches up. In nixpkgs a binary release is only intended to be
> distributed if there is no from-source build available.
>
> On Mon, Dec 14, 2020 at 2:18 PM Atemu <notifications@github.com> wrote:
>
>> What migration? If the user wanted to switch back, all they'd need to do
>> would be to s/anki-bin/anki/ in their environment declaration.
>>
>> —
>> You are receiving this because you commented.
>> Reply to this email directly, view it on GitHub
>> <https://github.com/NixOS/nixpkgs/pull/106638#issuecomment-744433732>,
>> or unsubscribe
>> <https://github.com/notifications/unsubscribe-auth/AAYB5ZWEK75JJWBF7RSKX6TSUYGCBANCNFSM4UWHTODQ>
>> .
>>
>
