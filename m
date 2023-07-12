From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g3kb-switch: init at 1.3
Date: Wed, 12 Jul 2023 10:12:02 +0000
Message-ID: <243032.c1632229392@nixpkgs.nixlore.dev>
In-Reply-To: <243032@nixpkgs.nixlore.dev>
References: <243032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243032#issuecomment-1632229392
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot enable bash-completion and zsh-completion because

```
-- Installing: /nix/store/r1bjrar6mqsvwrd4ymcv2phzvdjvswai-bash-completion-2.11/share/bash-completion/completions/g3kb-switch
CMake Error at cmake_install.cmake:54 (file):
  file INSTALL cannot copy file "/build/source/g3kb-switch-completion.bash"
  to
  "/nix/store/r1bjrar6mqsvwrd4ymcv2phzvdjvswai-bash-completion-2.11/share/bash-completion/completions/g3kb-switch":
  Permission denied.
```
