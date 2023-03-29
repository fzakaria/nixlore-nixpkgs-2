From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-early-access: fix build error due to warning as errors
Date: Wed, 29 Mar 2023 12:29:03 +0000
Message-ID: <220931.c1488512049@nixpkgs.nixlore.dev>
In-Reply-To: <220931@nixpkgs.nixlore.dev>
References: <220931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220931#issuecomment-1488512049
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This appears to break yuzu-mainline. Maybe you can just do a hook like this instead?
> 
> ```nix
> postPatch = ''
>   sed -i '/-Werror/d' src/common/CMakeLists.txt
> '';
> ```

Fixed!
