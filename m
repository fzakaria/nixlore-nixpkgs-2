From: "osintowl" <osintowl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] synergy: 1.13.1.41 -> 1.14.1.32
Date: Tue, 02 Nov 2021 20:37:08 +0000
Message-ID: <143683.c958147667@nixpkgs.nixlore.dev>
In-Reply-To: <143683@nixpkgs.nixlore.dev>
References: <143683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143683#issuecomment-958147667
X-GitHub-Login: osintowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you and sorry!

On Tue, Nov 2, 2021 at 1:40 PM Jonathan Ringer ***@***.***>
wrote:

> How to rebase:
>
> # finding the common merge base will avoid pinging all CODEOWNERs
> common=$(git merge-base origin/master origin/staging)
> git rebase --onto=$common HEAD~1 # or however many commits you want to pull
> git push .. ... --force
>
> then change the base branch in the github PR from master -> staging
>
> See https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch
> for more details on staging branch
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/143683#issuecomment-958029334>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AEAHD3FDDRZJKLD5BTPS4O3UKA5DVANCNFSM5G7TDJNQ>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
>

--
Zachary Hunsaker
Interim Security Engineer II
NCAR - Wyoming Supercomputing Center
***@***.***
307-996-4327

##########################################
GCIH, GWAPT, GPYC, GIAC Advisory Board, CHFI
