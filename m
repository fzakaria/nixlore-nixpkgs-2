From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searx: drop
Date: Tue, 03 Oct 2023 16:25:33 +0000
Message-ID: <258813.rc1344398559@nixpkgs.nixlore.dev>
In-Reply-To: <258813.patch.ad1f57095f77@nixpkgs.nixlore.dev>
References: <258813@nixpkgs.nixlore.dev> <258813.patch.ad1f57095f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258813#discussion_r1344398559
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1632,6 +1632,7 @@ mapAliases ({
>    scrollkeeper = throw "'scrollkeeper' has been removed due to deprecated LibXML2 headers"; # Added 2022-11-08
>    scyther = throw "scyther has been removed since it currently only supports Python 2, see https://github.com/cascremers/scyther/issues/20"; # Added 2021-10-07
>    sdlmame = throw "'sdlmame' has been renamed to/replaced by 'mame'"; # Converted to throw 2023-09-10
> +  searx = throw "'searx' has been removed as it is unmaintained. Please switch to searxng"; # Added 2023-10-03

> 'searx' has been removed as it is unmaintained. Please switch to searxng

Can you put that in the commit message? I had to scroll a lot to find this info.
