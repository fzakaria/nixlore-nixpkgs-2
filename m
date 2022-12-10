From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manpages: Explain nixos-rebuild -I option and how to build manpages
Date: Sat, 10 Dec 2022 15:11:06 +0000
Message-ID: <205311.rc1045096713@nixpkgs.nixlore.dev>
In-Reply-To: <205311.patch.83b917a960d1@nixpkgs.nixlore.dev>
References: <205311@nixpkgs.nixlore.dev> <205311.patch.83b917a960d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205311#discussion_r1045096713
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
> @@ -647,6 +647,20 @@
> [...]
> 
> +   <varlistentry>
> +    <term>
> +     <envar>NIX_PATH</envar>
> +    </term>
> +    <listitem>
> +     <para>
> +      A colon-separated list of directories used to look up Nix expressions enclosed in angle brackets (i.e., &lt;nixpkgs&gt;). Example

```suggestion
      A colon-separated list of directories used to look up Nix expressions enclosed in angle brackets (e.g., &lt;nixpkgs&gt;). Example
```
