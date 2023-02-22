From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-language-nodejs: init at 3.47.0
Date: Wed, 22 Feb 2023 13:38:08 +0000
Message-ID: <202462.c1440032542@nixpkgs.nixlore.dev>
In-Reply-To: <202462@nixpkgs.nixlore.dev>
References: <202462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202462#issuecomment-1440032542
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like it downloaded some more stuff with 
```
                pkgs.pulumi # I removed the -bin suffix
                pkgs.nodejs
                pulumiPackages.pulumi-language-nodejs
```
but still fails with the same error  `It looks like the Pulumi SDK has not been installed. Have you run npm install or yarn install?`. What's your process ? do you export an environment variable   ? do i need `pulumi.withSdk( pulumi-language-nodejs )`. Do you have a public project I could consult on how to use that ?
