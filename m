From: "chadmiller" <chadmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zpool-iostat-viz: init at unstable-2021-11-13
Date: Sat, 04 Dec 2021 12:25:18 +0000
Message-ID: <148565.c986019182@nixpkgs.nixlore.dev>
In-Reply-To: <148565@nixpkgs.nixlore.dev>
References: <148565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148565#issuecomment-986019182
X-GitHub-Login: chadmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are tags representing stable milestones. Expect proper releases next
time

--
Chad Miller    chad.org

On Sat, Dec 4, 2021, 06:32 Maciej Krüger ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/tools/filesystems/zpool-iostat-viz/default.nix
> <https://github.com/NixOS/nixpkgs/pull/148565#discussion_r762416865>:
>
> > @@ -0,0 +1,40 @@
> +{ lib
> +, fetchFromGitHub
> +, python3Packages
> +, installShellFiles
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "zpool-iostat-viz";
> +  version = "cdd8f3d882ab7a9990fb2d26af3e5b2bcc4bb312";
>
> commonly unstable-MM-DD-YYYY is used
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/148565#pullrequestreview-823261905>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACGIDWBFDGXOOKJMQSIUQTUPH33FANCNFSM5JLM2QVA>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
>
