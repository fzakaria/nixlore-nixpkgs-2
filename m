From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfstudioviewer: mark broken
Date: Mon, 09 Oct 2023 20:08:51 +0000
Message-ID: <241972.rc1350749253@nixpkgs.nixlore.dev>
In-Reply-To: <241972.patch.f89d78b67440@nixpkgs.nixlore.dev>
References: <241972@nixpkgs.nixlore.dev> <241972.patch.f89d78b67440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241972#discussion_r1350749253
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -40,6 +40,10 @@ in
>        sha256 = "sha256-QXNsH1T+ItV3s9r8CnwgRUo1mhVbe8LkEun9gUmlVQg=";
>      };
>      jdk = jdk17;
> +
> +    # Bad hash, got sha256-afRhx9VCVRFUJoUnqs1bzF0yXpz3yEgLiFjMRB9xvsk=

Nowadays upstream uses this link: https://download.qoppa.com/pdfstudioviewer/PDFStudioViewer_linux64.sh ...
