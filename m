From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix -qt build
Date: Thu, 12 May 2022 09:02:34 +0000
Message-ID: <172451.c1124718407@nixpkgs.nixlore.dev>
In-Reply-To: <172451@nixpkgs.nixlore.dev>
References: <172451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172451#issuecomment-1124718407
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Built locally including libreoffice-still and libreoffice-fresh?
>
>-qt builds (and runs) locally. -fresh and -still are currently building (which takes *forever* on my hardware).

So it does on mine, but I am also on the go now…

>> I am not exactly happy with the fact that nixpkgs-fmt makes the argument list a few screens long, but apparently someone tries to run nixpkgs-fmt from time
>> to time anyway, so eventually this ladder will sneak in, and it can as well be now.
>
>I don’t particularly like the “one argument per line” aspect of nixpkgs-fmt, but I definitely dislike it less than having style discussions based on preference. IMHO, an ugly standard formatter is still better than not having one.

I am indifferent to ugly and I think that the proper policy for many places is written code style, and whatever is allowed goes if the submitter can say honestly they find this the most readable option. But this approach is apparently «in the wrong direction» to be adopted by Nixpkgs.

I think that splitting the argument list like that goes from ugly to bad usability around 25-line cutoff, but well, navigating LibreOffice expressions is complicated either way, so it doesn't really make things much worse, things are bad on their own.

>Will wait for the builds to finish here and then merge if otherwise OK. Thank you for reviewing!

Thanks for the fixes!
