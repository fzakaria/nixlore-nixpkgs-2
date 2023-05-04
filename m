From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 04:11:03 +0000
Message-ID: <229770.rc1184523515@nixpkgs.nixlore.dev>
In-Reply-To: <229770.patch.d161ef5631ae@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.patch.d161ef5631ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1184523515
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
> @@ -0,0 +1,58 @@
> [...]
> +  vendorHash = "sha256-Atm7zfnDambN/BmmUf4BG0yUz/y6xWzf0reDw3Ad41s=";
> +}
> +```
> +
> +## Flutter packages {#ssec-dart-flutter}
> +
> +The function `buildFlutterPackage` builds Flutter applications.
> +

```suggestion
The deps.json file has to be always provided when packaging in nixpkgs.
Sometimes, you may also need to include a pubspec.lock, if upstream doesn't ship that.
The builder will generate these files for you and assist in saving them.
```
