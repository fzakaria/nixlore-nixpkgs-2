From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 27 Oct 2022 00:09:07 +0000
Message-ID: <189539.rc1006286540@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988732615@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988732615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r1006286540
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -275,6 +275,51 @@ mkYarnPackage rec {
> [...]
> +    homepage = "https://flood.js.org";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ winter ];
> +  };
> +}
> +```
> +
> +#### Arguments {#javascript-buildNpmPackage-arguments}

Still not sure about this -- why is this better?
