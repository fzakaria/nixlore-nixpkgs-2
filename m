From: "codpengu" <codpengu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose-language-service: init at 0.1.3
Date: Sat, 15 Apr 2023 15:34:16 +0000
Message-ID: <225844.c1509872953@nixpkgs.nixlore.dev>
In-Reply-To: <225844@nixpkgs.nixlore.dev>
References: <225844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225844#issuecomment-1509872953
X-GitHub-Login: codpengu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to add this one too. Although wouldn't it be better to define this in `node-packages.nix`? It's already available in npm. For example u probably could add:

```
 "@microsoft/compose-language-service-1.3.0" = {
      name = "_at_microsoft_slash_compose-language-service";
      packageName = "@microsoft/compose-language-service";
      version = "1.3.0";
      src = fetchurl {
        url = "https://registry.npmjs.org/@microsoft/compose-language-service/-/compose-language-service-1.3.0.tgz";
        sha512 = "2ejg8I/7P8Mb4uGsLKZ+bJkQsq95wMyF/mino3TqpB6+hoi5OaeL1ozCfm4GQhKDkC/TGrhljGxXtgwA5G2+7g==";
      };
    };
```
