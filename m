From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint.python.pkgs.octolapse: init at 0.4.1
Date: Sun, 28 Nov 2021 21:30:55 +0000
Message-ID: <136513.rc757953753@nixpkgs.nixlore.dev>
In-Reply-To: <136513.rc757794820@nixpkgs.nixlore.dev>
References: <136513@nixpkgs.nixlore.dev> <136513.rc757794820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136513#discussion_r757953753
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -399,6 +399,29 @@ in {
> [...]
> +    src = fetchFromGitHub {
> +      owner = "FormerLurker";
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "13q20g7brabplc198jh67lk65rn140r8217iak9b2jy3in8fggv4";
> +    };
> +
> +    pythonImportsCheck = [ "file_read_backwards" ];

Makes sense to me. If everything else looks good, I'll go ahead and **comment out the check**, it may be sensible to add it at a later time when the import works.
