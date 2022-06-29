From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add changelogger package
Date: Wed, 29 Jun 2022 01:52:42 +0000
Message-ID: <179450.rc909129693@nixpkgs.nixlore.dev>
In-Reply-To: <179450.patch.b607d51a88ef@nixpkgs.nixlore.dev>
References: <179450@nixpkgs.nixlore.dev> <179450.patch.b607d51a88ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179450#discussion_r909129693
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/changelogger/default.nix b/pkgs/tools/misc/changelogger/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to manage your changelog file in Markdown";
> +    homepage    = "https://github.com/MarkusFreitag/changelogger";
> +    changelog   = "https://github.com/MarkusFreitag/changelogger/blob/v${version}/CHANGELOG.md";
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ tomsiewert ];

No need for pretty tabulation here.

```suggestion
    description = "A tool to manage your changelog file in Markdown";
    homepage = "https://github.com/MarkusFreitag/changelogger";
    changelog = "https://github.com/MarkusFreitag/changelogger/blob/v${version}/CHANGELOG.md";
    license = licenses.mit;
    maintainers = with maintainers; [ tomsiewert ];
```
