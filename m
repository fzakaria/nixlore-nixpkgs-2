From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/doc: Convert more articles to CommonMark
Date: Sat, 11 Sep 2021 18:28:24 +0000
Message-ID: <137082.rc706646816@nixpkgs.nixlore.dev>
In-Reply-To: <137082.patch.7fb52b1325a3@nixpkgs.nixlore.dev>
References: <137082@nixpkgs.nixlore.dev> <137082.patch.7fb52b1325a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137082#discussion_r706646816
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -0,0 +1,479 @@
> [...]
> +    ```
> +
> +2.  Add the *root* partition. This will fill the disk except for the end
> +    part, where the swap will live, and the space left in front (512MiB)
> +    which will be used by the boot partition.
> +
> +    ```ShellSession
> +    # parted /dev/sda -- mkpart primary 512MiB -8GiB

```suggestion
    $ parted /dev/sda -- mkpart primary 512MiB -8GiB
```
