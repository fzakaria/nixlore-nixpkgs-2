From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] honk: init at 0.9.8
Date: Fri, 25 Nov 2022 16:07:52 +0000
Message-ID: <202698.rc1032577942@nixpkgs.nixlore.dev>
In-Reply-To: <202698.patch.cdb450dcbaed@nixpkgs.nixlore.dev>
References: <202698@nixpkgs.nixlore.dev> <202698.patch.cdb450dcbaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202698#discussion_r1032577942
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5734,6 +5734,12 @@
>      githubId = 15371828;
>      name = "Hugo Lageneste";
>    };
> +  huyngo = {
> +    email = "huyngo@disroot.org";
> +    github = "Huy-Ngo";
> +    name = "Ngô Ngọc Đức Huy";
> +    fingerprint = "DF12 23B1 A9FD C5BE 3DA5  B6F7 904A F1C7 CDF6 95C3";

```suggestion
    github = "Huy-Ngo";
    githubId = 19296926;
    name = "Ngô Ngọc Đức Huy";
    keys = [{
      fingerprint = "DF12 23B1 A9FD C5BE 3DA5  B6F7 904A F1C7 CDF6 95C3";
    }];
```
The githubId can be found at https://api.github.com/users/[username]

Please also split the changes to this file into a separate commit with message "maintainers: add huyngo"
