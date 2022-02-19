From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mysql: harden default configuration
Date: Sat, 19 Feb 2022 14:04:13 +0000
Message-ID: <160310.c1046024896@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310#issuecomment-1046024896
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not actually sure about that. Do you have any idea where to look? I see no mentions in their patches or scripts. 

On February 19, 2022 4:35:43 PM GMT+03:00, Aaron Andersen ***@***.***> wrote:
>> CentOS at least doesn't have anonymous users nor `test` database out of the box. Someone mentioned it to me before, so I checked and on CentOS 9 this appears to be true.
>
>I feel like Debian and Ubuntu don't remove any of that, counting on the sysadmin to take care of it... but i can't recall. How does CentOS remove these users and databases?
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/160310#issuecomment-1046020203
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
