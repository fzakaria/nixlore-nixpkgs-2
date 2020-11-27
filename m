From: "wayofthepie" <wayofthepie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert coq to commonmark
Date: Fri, 27 Nov 2020 09:17:02 +0000
Message-ID: <105120.rc531473640@nixpkgs.nixlore.dev>
In-Reply-To: <105120.rc531459270@nixpkgs.nixlore.dev>
References: <105120@nixpkgs.nixlore.dev> <105120.rc531459270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105120#discussion_r531473640
X-GitHub-Login: wayofthepie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/index.xml b/doc/languages-frameworks/index.xml
> @@ -9,7 +9,7 @@
>   <xi:include href="android.section.xml" />
>   <xi:include href="beam.section.xml" />
>   <xi:include href="bower.xml" />
> - <xi:include href="coq.xml" />
> + <xi:include href="coq.section.xml" />

Currently the markdown gets converted back into docbook first and that is what gets rendered to html. This reads that markdown -> docbook converted output.
