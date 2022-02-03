From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-small: prune more obsolete software
Date: Thu, 03 Feb 2022 03:26:31 +0000
Message-ID: <157886.c1028568104@nixpkgs.nixlore.dev>
In-Reply-To: <157886@nixpkgs.nixlore.dev>
References: <157886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157886#issuecomment-1028568104
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably also keep mdadm. Otherwise this looks fairly good to
me. 

On February 2, 2022, GitHub ***@***.***> wrote:
>  We definitely want to keep cpio, it is used for generating initrds.
>  
>  On February 2, 2022, GitHub ***@***.***> wrote:
>  > @jonringer commented on this pull request.
>  >
>  
>  > In pkgs/top-level/release-small.nix
>  >
> <https://github.com/NixOS/nixpkgs/pull/157886#discussion_r798117707>:
>  >
>  
>  > @@ -33,20 +33,17 @@ with import ./release-lib.nix { inherit
>  supportedSystems nixpkgsArgs; }; classpath = linux; cmake = all;
>  coreutils = all; - cpio = all;
>  > These assumptions are based upon
> <https://www.gnu.org/software/cpio/>
>  >
>  > I haven't actually heard of the tool before today.
>  >
>  
>  —
>  Reply to this email directly, view it on GitHub
>  <https://github.com/NixOS/nixpkgs/pull/157886#discussion_r798117707>,
> or
>  unsubscribe <https://github.com/notifications/unsubscribe-
>  auth/AAASXLF7TI3D5JWEODLCJSTUZHCBNANCNFSM5NM4YZOA>.
>  Triage notifications on the go with GitHub Mobile for iOS
>  <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-
>  email&mt=8&pt=524675> or Android
>  <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-
>  email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>  You are receiving this because you were mentioned.Message ID:
>  ***@***.***>
>  
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/157886#issuecomment-
> 1028567436>, or unsubscribe
> <https://github.com/notifications/unsubscribe-
> auth/AAASXLBQMHMEDQLHDPLX6ADUZHYRFANCNFSM5NM4YZOA>.
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-
> email&mt=8&pt=524675> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-
> email%26utm_medium%3Demail%26utm_source%3Dgithub>.
> You are receiving this because you are subscribed to this
> thread.Message ID: ***@***.***>
>
