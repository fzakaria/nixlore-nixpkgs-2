From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreoffice-still: 7.1.8.1 -> 7.2.6.2
Date: Sun, 08 May 2022 17:02:40 +0000
Message-ID: <172046.rc867517727@nixpkgs.nixlore.dev>
In-Reply-To: <172046.patch.62e689da1287@nixpkgs.nixlore.dev>
References: <172046@nixpkgs.nixlore.dev> <172046.patch.62e689da1287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172046#discussion_r867517727
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/src-still/override.nix b/pkgs/applications/office/libreoffice/src-still/override.nix
> @@ -4,10 +4,10 @@ attrs:
>    postConfigure = attrs.postConfigure + ''
>      sed -e '/CPPUNIT_TEST(Import_Export_Import);/d' -i './sw/qa/inc/swmodeltestbase.hxx'
>    '';
> -  configureFlags = attrs.configureFlags ++ [
> +    configureFlags = attrs.configureFlags ++ [

this white-space change appears to be unintended
