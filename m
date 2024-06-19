From: "abhisekp" <abhisekp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Wed, 19 Jun 2024 13:00:07 +0000
Message-ID: <223151.c2178665033@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-2178665033
X-GitHub-Login: abhisekp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>     LANGUAGE = "C.UTF-8"
>     LANG="C.UTF-8"
>     LC_COLLATE="C.UTF-8"
>     LC_CTYPE="C.UTF-8"
>     LC_MONETARY="C.UTF-8"
>     LC_NUMERIC="C.UTF-8"
>     LC_TIME="C.UTF-8"
>     LC_MESSAGES="C.UTF-8"
>     LC_ALL="C.UTF-8"
>     
>     helped me
> ```

This works while running Ansible under WSL
