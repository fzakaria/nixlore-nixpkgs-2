From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia: unbreak
Date: Mon, 28 Jun 2021 21:02:17 +0000
Message-ID: <128498.c870038856@nixpkgs.nixlore.dev>
In-Reply-To: <128498@nixpkgs.nixlore.dev>
References: <128498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128498#issuecomment-870038856
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me. Although I wonder, why not remove the specific version from the dependencies instead of replacing them? That looks less painful to maintain.
> 
> ```
> -    "click==7.1.2",  # For the CLI
> +    "click",  # For the CLI
> ```

didn't think of it, might as well. In theory major version bumps could come with breaking changes but in this particular case I think it didn't.
