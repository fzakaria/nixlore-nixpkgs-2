From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 3.1.11 -> 3.4.3
Date: Fri, 31 Dec 2021 14:33:39 +0000
Message-ID: <152702.rc777015313@nixpkgs.nixlore.dev>
In-Reply-To: <152702.patch.6a923a042731@nixpkgs.nixlore.dev>
References: <152702@nixpkgs.nixlore.dev> <152702.patch.6a923a042731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152702#discussion_r777015313
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -75,7 +75,7 @@ mkDerivation rec {
>      repo = "tdesktop";
>      rev = "v${version}";
>      fetchSubmodules = true;
> -    sha256 = "0hpcsraw3gx37wk3r88q51qf68ny0kb3kd6slnklwf22d1jqr3fn";
> +    sha256 = "1397rsb1srzzfvbbqafhpf1jpx8iz13vj8y6gyq44gr9zq54iwcm";

```suggestion
    sha256 = "0sgfhicb81a5cn05f9zi7333kwh76qbnija1fyw0cxrrwap9d73m";
```
Sirs, this is 3.4.0's hash.
