From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: Include libnghttp2 in the FHS.
Date: Sun, 05 Mar 2023 18:07:01 +0000
Message-ID: <219632.c1455161756@nixpkgs.nixlore.dev>
In-Reply-To: <219632@nixpkgs.nixlore.dev>
References: <219632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219632#issuecomment-1455161756
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhogenson do you have testing instructions for this?

I did

```
export NIXPKGS_ALLOW_UNFREE=1
nixpkgs-review pr 219632
./results/lutris/bin/lutris
```

and got this window:

![image](https://user-images.githubusercontent.com/10541219/222977772-2da721be-8310-4b4d-bf33-ee8fe787aa48.png)
