From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Fri, 27 Oct 2023 21:23:57 +0000
Message-ID: <158513.rc1375056073@nixpkgs.nixlore.dev>
In-Reply-To: <158513.r1702556000@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.r1702556000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r1375056073
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -236,6 +236,8 @@
>  
>  - `services.keyd` changed API. Now you can create multiple configuration files.
>  
> +- The [PAM module for libpwquality](https://github.com/libpwquality/libpwquality/) is available for use. One can configure it using the `security.pam.pwquality`` options.

```suggestion
- The [PAM module for libpwquality](https://github.com/libpwquality/libpwquality/) is available for use. One can configure it using the `security.pam.pwquality` options.
```
