From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.05] awscli2: 2.5.6 -> 2.7.9
Date: Thu, 30 Jun 2022 22:20:14 +0000
Message-ID: <179393.rc911484520@nixpkgs.nixlore.dev>
In-Reply-To: <179393.patch.2bd1a2604bb6@nixpkgs.nixlore.dev>
References: <179393@nixpkgs.nixlore.dev> <179393.patch.2bd1a2604bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179393#discussion_r911484520
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -67,6 +67,7 @@ with py.pkgs; buildPythonApplication rec {
>    postPatch = ''
>      substituteInPlace setup.cfg \

This looks like a good use case for `pythonRelaxDeps`. Maybe in the next bump on `master`.
