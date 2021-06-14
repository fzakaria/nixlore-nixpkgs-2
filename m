From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termpdfpy is broken
Date: Mon, 14 Jun 2021 08:01:15 +0000
Message-ID: <126384.c860474426@nixpkgs.nixlore.dev>
In-Reply-To: <126384@nixpkgs.nixlore.dev>
References: <126384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126384#issuecomment-860474426
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pca006132 you seem to have a good grasp of the situation and I dont think I can fix this anytime soon so feel free to submit a patch and assign it to me.

I tried fixing it this afternoon but I cannot fix it. Things I tried:
1. Patching the `config.h` file via adding command to `postPatch`: Same error message.
2. Adding `HAVE_GLFW=no` to `makeFlags`: Same error message.
3. Modifying `makeFlags` to flags used in the shell script mentioned above: Compilation error, cannot find some header files from third-party libraries.

No idea now.
