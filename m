From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchfirefoxaddon: Allow overriding the src and add a test for it
Date: Thu, 07 Oct 2021 15:19:13 +0000
Message-ID: <140337.c937895499@nixpkgs.nixlore.dev>
In-Reply-To: <140337@nixpkgs.nixlore.dev>
References: <140337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140337#issuecomment-937895499
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This test suceeds for me
> 
> ```shell
> ❯ nix build .#fetchFirefoxAddon.tests.simple -L
> image_search_options> trying https://addons.mozilla.org/firefox/downloads/file/3059971/image_search_options-3.0.12-fx.xpi
> image_search_options>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> image_search_options>                                  Dload  Upload   Total   Spent    Left  Speed
> image_search_options>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> image_search_options> 100  147k  100  147k    0     0   190k      0 --:--:-- --:--:-- --:--:--  190k
> image-search-options-salted> firefox addon image-search-options-salted-5ydh6f62q841 into /nix/store/shvcww7zkb624qnqsrjwa7gs91il09c1-image-search-options-salted-5ydh6f62q841
> ```
> 
> on
> 
> ```shell
> ❯ nix-info
> system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.4pre20210908_3c56f62, nixpkgs: /nix/store/1y8fdj2a951by77n3vfpi6jyhmj2fvyg-source
> ```
> 
> What system are you trying to build it on?

this pr succeeds for me too

 
> Is there anything blocking this pull request?

i was waiting for you to approve/comment
