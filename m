From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcctl: init at 1.0.0.alpha5
Date: Sun, 06 Nov 2022 00:49:36 +0000
Message-ID: <199609.c1304680939@nixpkgs.nixlore.dev>
In-Reply-To: <199609@nixpkgs.nixlore.dev>
References: <199609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199609#issuecomment-1304680939
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a doubt regarding completions. How would one add them for a package? Is it even possible? In the original `kcctl` repo, it says this after instructing to download the package itself:

> It is recommended to install the bash/zsh completion script _kcctl_completion_:
> ```shell
> wget https://raw.githubusercontent.com/kcctl/kcctl/main/kcctl_completion
> . kcctl_completion
> ```

Is there any way to achieve this in the installation of a derivation? I'm not sure it's possible, as I think the user's shell is not known when installing (the script being shell-dependent), and I haven't found this addressed in other derivation.
