From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: fix source fetching
Date: Tue, 11 Oct 2022 07:27:49 +0000
Message-ID: <172786.c1274212565@nixpkgs.nixlore.dev>
In-Reply-To: <172786@nixpkgs.nixlore.dev>
References: <172786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172786#issuecomment-1274212565
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm open to other suggested fixes. This package is currently broken.

On May 13, 2022 11:59:03 AM PDT, Sandro ***@***.***> wrote:
***@***.*** commented on this pull request.
>
>
>
>> @@ -21,8 +21,8 @@
> 
> { fullVersion
> , url
>-, hash ? null
>-, sha256 ? null
>+, hash ? ""
>+, sha256 ? ""
> , supportedCudaVersions ? [ ]
> }:
> 
>
>but now you can't input an empty hash to calculate the hash for the first time.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/172786#discussion_r872698554
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
