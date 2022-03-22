From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Tue, 22 Mar 2022 07:55:06 +0000
Message-ID: <160343.c1074843852@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1074843852
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsure if it would help but at least with several of *gl related errors I ended up setting:
> 
> ```
>   hardware = {
>     opengl = {
>       driSupport32Bit = true;
>       setLdLibraryPath = true;
>     };
>   };
> ```

Unfortunately, that will not help in the build sandbox.
