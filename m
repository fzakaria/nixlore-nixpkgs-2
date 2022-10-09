From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nodePackages.*] Make `node` packages play well with `nix-direnv`
Date: Sun, 09 Oct 2022 19:01:07 +0000
Message-ID: <195268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195268
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I would like to use the project [`prettier`](https://prettier.io/) in my projects. Therefore, I updated the `.envrc` file with the line:

```
use flake github:NixOS/nixpkgs#nodePackages.prettier
```

Then once [`nix-direnv`](https://github.com/nix-community/nix-direnv) is done with the reloading of the file, I should have the `prettier` binary available in the shell, and it's not the case, only the `nodejs` binary is provided.

I'm opening this issue to discuss the possibility to have that feature.

Related blog post: https://determinate.systems/posts/nix-direnv
People that would be interesting in this: @lucperkins , me
Related tweets: https://twitter.com/drupol/status/1578426720004227073

Ping: @svanderburg 

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195268
