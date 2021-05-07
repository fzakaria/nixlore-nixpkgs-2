From: "evalexpr" <evalexpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pushbullet: add missing dependency
Date: Fri, 07 May 2021 21:01:34 +0000
Message-ID: <122080.c834777126@nixpkgs.nixlore.dev>
In-Reply-To: <122080@nixpkgs.nixlore.dev>
References: <122080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122080#issuecomment-834777126
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You will have to use
> 
> ```nix
> preCheck = ''
>   export PUSHBULLET_API_KEY=""
> '';
> 
> disabledTests = [
>   "test_e2e"
>   "test_auth"
> ];
> ```

Yup, got it
