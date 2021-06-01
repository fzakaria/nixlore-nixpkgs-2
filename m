From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: don't use --reuse-key
Date: Tue, 01 Jun 2021 13:25:59 +0000
Message-ID: <124950.rc643100778@nixpkgs.nixlore.dev>
In-Reply-To: <124950.patch.632c8e1d54e2@nixpkgs.nixlore.dev>
References: <124950@nixpkgs.nixlore.dev> <124950.patch.632c8e1d54e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124950#discussion_r643100778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -804,6 +804,16 @@ environment.systemPackages = [
>       the deprecated <option>services.radicale.config</option> is used.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     In the <option>security.acme</option> module, use of <literal>--reuse-key</literal>
> +     parameter  for Lego has been removed. It was introduced for HKPK, but this security

```suggestion
     parameter for Lego has been removed. It was introduced for HKPK, but this security
```
