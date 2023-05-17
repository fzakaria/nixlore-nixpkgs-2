From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Wed, 17 May 2023 13:38:51 +0000
Message-ID: <226088.c1551417768@nixpkgs.nixlore.dev>
In-Reply-To: <226088@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#issuecomment-1551417768
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by "doesn't work"? Do you mean that it is essentially ignored?

On 17 May 2023 15:56:47 GMT+03:00, Azat Bahawi ***@***.***> wrote:
>Looks like this introduced a regression in configuration. Setting for example `services.syncthing.settings.options.autoUpgradeIntervalH` or `services.syncthing.settings.folders.${name}.versioning.params` doesn't work anymore for me.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/226088#issuecomment-1551342897
>You are receiving this because you modified the open/close state.
>
>Message ID: ***@***.***>
