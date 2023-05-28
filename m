From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antidote: init at 1.8.6
Date: Sun, 28 May 2023 07:04:55 +0000
Message-ID: <234462.rc1208386333@nixpkgs.nixlore.dev>
In-Reply-To: <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
References: <234462@nixpkgs.nixlore.dev> <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234462#discussion_r1208386333
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6364,6 +6366,14 @@
> [...]
>      }];
>    };
> +
> +  hitsmaxft = {
> +    name = "Bhe Hongtyu";
> +    email = "mfthits@gmail.com";
> +    github = "hitsmaxft";
> +    githubId = 352727;

There is a trailing whitespace causing the EditorConfig check to fail.
```suggestion
    githubId = 352727;
```

Additionally, entries in the list should not be separated by empty lines.
