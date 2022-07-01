From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gourou: init at 0.7.2
Date: Fri, 01 Jul 2022 09:10:42 +0000
Message-ID: <179678.rc911775308@nixpkgs.nixlore.dev>
In-Reply-To: <179678.rc911600496@nixpkgs.nixlore.dev>
References: <179678@nixpkgs.nixlore.dev> <179678.rc911600496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179678#discussion_r911775308
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gourou/base64.patch b/pkgs/development/libraries/gourou/base64.patch
> @@ -0,0 +1,143 @@
> +diff --git a/include/base64.h b/include/base64.h
> +new file mode 100644
> +index 000000000000..cdfdc04d0bb1
> +--- /dev/null
> ++++ b/include/base64.h

Since it is a gist, you can just fetch it using `fetchgit` or even with `fetchzip` (by using `https://gist.github.com/<username>/<gist>/archive/<commit>.zip`) instead of doing this. Them just copy it after the `unpackPhase` inside the build directory.

This will avoid committing a big "patch" inside nixpkgs repository, and also will allow tracking of its origins better.
