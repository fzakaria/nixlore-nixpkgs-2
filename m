From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers-list: add a GDPR note, avoid unnecessary data collection
Date: Fri, 17 Jul 2020 12:16:25 +0000
Message-ID: <93343.rc456404448@nixpkgs.nixlore.dev>
In-Reply-To: <93343.patch.f13283c3f545@nixpkgs.nixlore.dev>
References: <93343@nixpkgs.nixlore.dev> <93343.patch.f13283c3f545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93343#discussion_r456404448
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23,6 +24,14 @@
>      - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
>      - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
>      - `keys` is a list of your PGP/GPG key IDs and fingerprints.
> +    - `pronoun` is your preferred pronoun, in the format accepted by https://pronoun.is:

```suggestion
    - `pronouns` are your preferred pronoun, in the format accepted by https://pronoun.is:
```
