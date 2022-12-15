From: "Grubben" <Grubben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyan: init at 0.2.0
Date: Thu, 15 Dec 2022 23:22:01 +0000
Message-ID: <202714.rc1050231189@nixpkgs.nixlore.dev>
In-Reply-To: <202714.rc1045350612@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev> <202714.rc1045350612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714#discussion_r1050231189
X-GitHub-Login: Grubben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nyan/default.nix b/pkgs/development/libraries/nyan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "nyan";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "SFTtech";
> +    repo = "nyan";
> +    rev = "7b5517f8c3c17b1fb2483f6dec882ccb84b70bbb";

I don't know why changing this would change this but I think this is beyond me
(Not sure how to show the error log so going to put it directly)

> trying https://github.com/SFTtech/nyan/archive/refs/tags/0.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: builder for '/nix/store/qjiy2g0l0yiizn2h618pifqbbs7smpab-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/SFTtech/nyan/archive/refs/tags/0.2.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/qjiy2g0l0yiizn2h618pifqbbs7smpab-source.drv'.
error: 1 dependencies of derivation '/nix/store/vx6zwd0mw76v6pgajyvfrn101345jdjr-nyan-0.2.drv' failed to build
