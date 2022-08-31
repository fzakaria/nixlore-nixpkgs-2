From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Wed, 31 Aug 2022 13:36:54 +0000
Message-ID: <188993.rc959597051@nixpkgs.nixlore.dev>
In-Reply-To: <188993.patch.1d41cff3dc4c@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev> <188993.patch.1d41cff3dc4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#discussion_r959597051
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -160,9 +160,9 @@ in
>            Needs to be a 64 byte long string of hexadecimal
>            characters. You can generate one by running
> 
> -          <screen>
> -          <prompt>$ </prompt>openssl rand -hex 64 >/path/to/secret_key_base_file
> -          </screen>
> +          <programlisting>

I wonder if we should have `<programlisting language="ShellSession">`. Some Markdown implementations sort of render the prompts correctly, e.g. GitHub (even though they still allow selecting the prompt, unlike our CSS for the `prompt` element from DocBook):
```ShellSession
$ openssl rand -hex 64 >/path/to/secret_key_base_file
```
