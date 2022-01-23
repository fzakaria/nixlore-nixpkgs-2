From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wluma: 4.0.0 -> 4.1.0
Date: Sun, 23 Jan 2022 03:30:40 +0000
Message-ID: <156112.rc790211620@nixpkgs.nixlore.dev>
In-Reply-To: <156112.patch.29dd066a556a@nixpkgs.nixlore.dev>
References: <156112@nixpkgs.nixlore.dev> <156112.patch.29dd066a556a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156112#discussion_r790211620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5709,6 +5709,26 @@
> [...]
> +    keys = [
> +
> +      # GitHub signing key
> +      {
> +        longkeyid = "rsa4096/0xDC7AE56AE98E02D7";
> +        fingerprint = "EC08 7AA3 DEAD A972 F015  6371 DC7A E56A E98E 02D7";
> +      }
> +

```suggestion
    keys = [
      # GitHub signing key
      {
        longkeyid = "rsa4096/0xDC7AE56AE98E02D7";
        fingerprint = "EC08 7AA3 DEAD A972 F015  6371 DC7A E56A E98E 02D7";
      }
```
