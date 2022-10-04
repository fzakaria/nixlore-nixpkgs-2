From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Tue, 04 Oct 2022 07:02:21 +0000
Message-ID: <162548.rc986499979@nixpkgs.nixlore.dev>
In-Reply-To: <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev> <162548.patch.bfe6e8baa318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#discussion_r986499979
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -34,7 +34,7 @@ mkShell {
>  }
>  ```
>  
> -This will produce a dotnet installation that has the dotnet 3.1, 3.0, and 2.1 sdk. The first sdk listed will have it's cli utility present in the resulting environment. Example info output:
> +This will produce a dotnet installation that has the dotnet 3.1, 3.0, and 2.1 sdk. The first sdk listed will have its cli utility present in the resulting environment. Example info output:

```suggestion
This will produce a dotnet installation that has the dotnet 3.1, 3.0, and 2.1 SDK. The first SDK listed will have its CLI utility present in the resulting environment. Example info output:
```
