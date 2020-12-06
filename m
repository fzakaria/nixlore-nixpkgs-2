From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: Converted Bower docs from xml to md
Date: Sun, 06 Dec 2020 06:19:03 +0000
Message-ID: <105021.rc536967459@nixpkgs.nixlore.dev>
In-Reply-To: <105021.patch.2eb20aa8ce72@nixpkgs.nixlore.dev>
References: <105021@nixpkgs.nixlore.dev> <105021.patch.2eb20aa8ce72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105021#discussion_r536967459
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/index.xml b/doc/languages-frameworks/index.xml
> @@ -7,8 +7,9 @@
>   </para>
>   <xi:include href="agda.section.xml" />
>   <xi:include href="android.section.xml" />
> + <xi:include href="bower.section.xml" />
>   <xi:include href="beam.section.xml" />
> - <xi:include href="bower.xml" />
> + <xi:include href="coq.xml" />

Looks like you accidentally added old coq include back.
