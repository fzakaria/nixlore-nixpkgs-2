From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable 4.2 fails to build with nixpkg version of lensfun 0.3.95
Date: Mon, 19 Feb 2024 20:09:25 +0000
Message-ID: <207610.c1953100202@nixpkgs.nixlore.dev>
In-Reply-To: <207610@nixpkgs.nixlore.dev>
References: <207610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207610#issuecomment-1953100202
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, darktable 4.6.x does not support that version of lensfun at all. It is an alpha version and was never officially released by the lensfun team. TBH it should've never been packaged.

I think we haven't changed it because it would impact people who are already using that version negatively.

I have an overlay version of the newer 0.3.4 if we are interested in packaging that. 

On February 19, 2024 11:22:51 AM PST, Szymon Scholz ***@***.***> wrote:
>@flokli @paperdigits still open but seems fixed. Is this still relevant?
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/207610#issuecomment-1953051536
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
