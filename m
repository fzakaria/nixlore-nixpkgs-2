From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: update
Date: Mon, 02 Jan 2023 08:45:19 +0000
Message-ID: <208510.rc1059893634@nixpkgs.nixlore.dev>
In-Reply-To: <208510.rc1059718534@nixpkgs.nixlore.dev>
References: <208510@nixpkgs.nixlore.dev> <208510.rc1059718534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208510#discussion_r1059893634
X-GitHub-Login: Vinetos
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

Jetbrains seems to no more support with no-JBR as they are patching OpenJDK feature on their side.  
Replacing this link seems to be the best to do.
