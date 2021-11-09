From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] your-editor: 1203 -> 1206
Date: Tue, 09 Nov 2021 21:12:47 +0000
Message-ID: <145241.rc746050608@nixpkgs.nixlore.dev>
In-Reply-To: <145241.rc746030854@nixpkgs.nixlore.dev>
References: <145241@nixpkgs.nixlore.dev> <145241.rc746030854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145241#discussion_r746050608
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "your-editor";
> -  version = "1203";
> +  version = "1205";

it is versioned despite not being tagged: https://github.com/kammerdienerb/yed/blob/master/src/version.h
the latest is actually 1206 now

It's probably a good idea to open an issue upstream to tag the releases so we don't have to keep track of the rev
