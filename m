From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.44.0 -> 0.45.0
Date: Wed, 30 Sep 2020 18:31:43 +0000
Message-ID: <99138.c701567073@nixpkgs.nixlore.dev>
In-Reply-To: <99138@nixpkgs.nixlore.dev>
References: <99138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99138#issuecomment-701567073
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have this problem?
> 
> ```
>   failures:
>       modules::directory::tests::directory_in_home
>       modules::directory::tests::fish_directory_in_home
>       modules::directory::tests::truncated_directory_in_home
> 
>   test result: FAILED. 447 passed; 3 failed; 26 ignored; 0 measured; 0 filtered out
> ```
> 
> I spent hours yesterday trying to figure it out. (well while doing other things between rebuilds)

Judging from the tests titles, writing to $HOME should result in a failure inside the build because of the sandbox.
