From: "skvl" <skvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: add option to configure bulk upload
Date: Wed, 04 Jan 2023 10:58:40 +0000
Message-ID: <209001.c1370777434@nixpkgs.nixlore.dev>
In-Reply-To: <209001@nixpkgs.nixlore.dev>
References: <209001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209001#issuecomment-1370777434
X-GitHub-Login: skvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to enable this via `extraOptions` too?
>
> ```
> services.nextcloud = {
>   extraOptions = {
>     bulkUpload.enable = true;
>   };
> };
> ```
>
> I would be really happy to keep the Nextcloud module slim and only add options which are reused in the module somewhere else. There are some other options in the Nextcloud module too which could be handled by `extraOptions` now and might not be required anymore ...

I don't yet know. I'm newbie in NixOS and Nixpkgs.

With this patch I fixed my client<>server problem
