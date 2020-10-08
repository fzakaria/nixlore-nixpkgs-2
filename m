From: "EuAndreh" <EuAndreh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-intl: init at 2.0.1
Date: Thu, 08 Oct 2020 17:00:08 +0000
Message-ID: <99544.c705700309@nixpkgs.nixlore.dev>
In-Reply-To: <99544@nixpkgs.nixlore.dev>
References: <99544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99544#issuecomment-705700309
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ivar <notifications@github.com> writes:

> @IvarWithoutBones requested changes on this pull request.
>
> Just 2 minor nits, otherwise LGTM :+1:
>
>
>
>> @@ -2705,6 +2705,10 @@
>        fingerprint = "67FE 98F2 8C44 CF22 1828  E12F D57E FA62 5C9A 925F";
>      }];
>    };
> +  euandreh = {
>
> This should be in a seperate commit.

👍, I'll rebase and split the commits.

>> @@ -0,0 +1,27 @@
> +{ lib
>
> I don't see `lib` being used anywhere.

It's used on `with lib.maintainers;`.
