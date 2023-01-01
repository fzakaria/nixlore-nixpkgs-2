From: "vsuharnikov" <vsuharnikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: update
Date: Sun, 01 Jan 2023 08:01:03 +0000
Message-ID: <208510.rc1059718534@nixpkgs.nixlore.dev>
In-Reply-To: <208510.patch.c1299c68b476@nixpkgs.nixlore.dev>
References: <208510@nixpkgs.nixlore.dev> <208510.patch.c1299c68b476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208510#discussion_r1059718534
X-GitHub-Login: vsuharnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
> @@ -3,56 +3,56 @@
> [...]
>      "idea-ultimate": {
>        "update-channel": "IntelliJ IDEA RELEASE",
>        "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-no-jbr.tar.gz",
> -      "version": "2022.2.3",
> +      "version": "2022.3.1",
>        "sha256": "7454d7e0b8f4e3d8d805dde645d28b842101bd77aea8b29125880c592e6b8c85",
> -      "url": "https://download.jetbrains.com/idea/ideaIU-2022.2.3-no-jbr.tar.gz",
> +      "url": "https://download.jetbrains.com/idea/ideaIU-2022.3.1-no-jbr.tar.gz",

404, also I can't find a related link with no-JBR in https://www.jetbrains.com/idea/download/other.html
I found https://youtrack.jetbrains.com/issue/IDEA-309170:
> That's correct; starting from 2022.3, we're no longer providing no-JBR distributions and corresponding patches. 
> I'll check what we can do to make the user experience better.

Should we replace this link by https://download.jetbrains.com/idea/ideaIU-2022.3.1.tar.gz and also in "url-template"?
