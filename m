From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 26 Jun 2023 18:43:18 +0000
Message-ID: <225513.c1608038539@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1608038539
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am on nixos, it might be due to overlaying julia from this PR over nixos-23.05.

I don't disagree that the preview window use is relevant, it was meant more as a workaround and to point out that when not using the window this error might go unnoticed for example in pluto and jupyter notebooks (even without an FHS env).

On 26 June 2023 19:30:54 CEST, fedeinthemix ***@***.***> wrote:
>> For me at the moment even when wrapped gks fails due to some qt mismatch;
>
>Are you on NixOS? If not, your system may be picking up some unintended system libraries.
>
>> however this error (as the one above) should only affect the window display
>
>That's an essential part of its use. I only save at the end of investigations.
>In addition, every package bundling binary JLLs will fail to work.
>
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1607920645
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
