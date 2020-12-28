From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Backport account missing fixes
Date: Mon, 28 Dec 2020 12:17:46 +0000
Message-ID: <107769.rc549327444@nixpkgs.nixlore.dev>
In-Reply-To: <107769.patch.15822fbdc97e@nixpkgs.nixlore.dev>
References: <107769@nixpkgs.nixlore.dev> <107769.patch.15822fbdc97e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107769#discussion_r549327444
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
> @@ -263,4 +263,28 @@ chmod 400 /var/lib/secrets/certs.secret
> [...]
>    </para>
>   </section>
> + <section xml:id="module-security-acme-fix-jws">
> +  <title>Fixing JWS Verification error</title>
> +
> +  <para>
> +   It is possible that your account credentials file may become corrupt and need
> +   to be regnerated. In this scenario lego will produce the error <literal>JWS verification error</literal>.

```suggestion
   to be regenerated. In this scenario lego will produce the error <literal>JWS verification error</literal>.
```
