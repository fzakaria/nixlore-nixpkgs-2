From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix test with gnupg 2.3
Date: Tue, 11 Jan 2022 13:34:42 +0000
Message-ID: <154547.rc782147272@nixpkgs.nixlore.dev>
In-Reply-To: <154547.patch.b0770408976e@nixpkgs.nixlore.dev>
References: <154547@nixpkgs.nixlore.dev> <154547.patch.b0770408976e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154547#discussion_r782147272
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
>      sha256 = "wfLO7kf2iXESItcgWvKj/npKnYwy5OCyStZviN9qR9M=";
>    };
>  
> +  patches = [ ./test-fix-support-for-gpgsm-in-gnupg-2.3.patch ];

Can you add a link to the upstream PR/ML, so we can track when it has landed upstream?
