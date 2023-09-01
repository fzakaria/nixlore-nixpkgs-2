From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdoctor: init at 1.0.1
Date: Fri, 01 Sep 2023 22:29:01 +0000
Message-ID: <252621.rc1313596260@nixpkgs.nixlore.dev>
In-Reply-To: <252621.rc1313037369@nixpkgs.nixlore.dev>
References: <252621@nixpkgs.nixlore.dev> <252621.rc1313037369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252621#discussion_r1313596260
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15780,6 +15780,12 @@
>        fingerprint = "B234 EFD4 2B42 FE81 EE4D  7627 F72C 4A88 7F9A 24CA";
>      }];
>    };
> +  sironheart = {

1. If you want to add yourself to the maintainers file:
   1. **Do not open a pull request for it**
   2. Use the same pull request you are opening for including a package
   3. In case of need, Google "how to split a pull request into two"
   4. The specific commit for adding yourself to the maintainers file should follow the exact template below - nothing more, nothing less:

   ```
   maintainers: add <handle>
   ```
2. When adding a new package, we do not need to know how many times you reviewed and fixed it before inclusion.
   1. Squash all those modifications, as if they never happened and you have wrote it perfectly at the first time
   2. The specific commit for adding a new package should follow the template below:

   ```
   <package name>: init at <version>

   <optional short description>
   ```
