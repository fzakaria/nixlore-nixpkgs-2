From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: small formatting improvements
Date: Sun, 06 Dec 2020 11:11:52 +0000
Message-ID: <105969.rc537015782@nixpkgs.nixlore.dev>
In-Reply-To: <105969.rc536943025@nixpkgs.nixlore.dev>
References: <105969@nixpkgs.nixlore.dev> <105969.rc536943025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105969#discussion_r537015782
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/subversion.xml b/nixos/doc/manual/configuration/subversion.xml
> @@ -93,23 +94,23 @@ services.httpd.extraModules = [
>      </para>
>      <para>
>  <screen>
> -<prompt>$ </prompt> svn create REPO_NAME

In the picture, you can see that the space before the command is selected. But the space is not a part of the command so it should not be copied.

To achieve that, the space needs to be inside the prompt:
```docbook
<prompt>$ </prompt>fooo
```
instead of outside it like you have here:
```docbook
<prompt>$</prompt> fooo
```
