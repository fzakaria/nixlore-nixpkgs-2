From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: unmaintain & mark as insecure
Date: Sat, 05 Jun 2021 23:05:21 +0000
Message-ID: <125732.rc646046362@nixpkgs.nixlore.dev>
In-Reply-To: <125732.rc645959712@nixpkgs.nixlore.dev>
References: <125732@nixpkgs.nixlore.dev> <125732.rc645959712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125732#discussion_r646046362
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -21,8 +21,11 @@ in mkRambox rec {
> [...]
>      homepage = "https://rambox.pro";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ ma27 ];
> +    maintainers = with maintainers; [ ];
>      platforms = ["i686-linux" "x86_64-linux"];
>      hydraPlatforms = [];
> +    knownVulnerabilities = [
> +      "Electron 7.2.4 is EOL and contains at least the following vulnerabilities: CVE-2020-6458, CVE-2020-6460 and more (https://www.electronjs.org/releases/stable?version=7)"

I guess Android kind of solves it, in that if you want to read lots of messages you can setup all the clients as apps on Android phone(s) and sync the notifications to your desktop with KDE Connect. And then you'd set up screen-sharing for replying. But buying a phone is probably not anyone's first choice of solution.
