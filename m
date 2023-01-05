From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 4.0.0 -> 4.2.0 & lensfun: 0.3.95 -> 0.3.3
Date: Thu, 05 Jan 2023 00:51:34 +0000
Message-ID: <208961.c1371603111@nixpkgs.nixlore.dev>
In-Reply-To: <208961@nixpkgs.nixlore.dev>
References: <208961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208961#issuecomment-1371603111
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By "it" you mean Python 3 and lxml?

On January 4, 2023 3:41:32 PM PST, Jan Tojnar ***@***.***> wrote:
>@jtojnar commented on this pull request.
>
>
>
>>    '';
> 
>   nativeBuildInputs = [ cmake pkg-config ];
>-  buildInputs = [ glib zlib libpng ];
>+  buildInputs = [ glib zlib libpng python3 python3.pkgs.lxml ];
>
>This should go to `nativeBuildInputs` since it is executed at build time. Also please add it to a separate line and add a comment that it is for the db conversion.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/208961#pullrequestreview-1236612236
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
