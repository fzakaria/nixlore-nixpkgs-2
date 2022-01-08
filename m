From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No packages in node_modules folder after successful mkYarnModules
Date: Sat, 08 Jan 2022 18:31:49 +0000
Message-ID: <136132.c1008096258@nixpkgs.nixlore.dev>
In-Reply-To: <136132@nixpkgs.nixlore.dev>
References: <136132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136132#issuecomment-1008096258
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working by adding `name` and `version` to package.json. It seems it is mandatory to have them to make it work. You can check with `nix log result/` if this is also your case. I got something like this:

```
warning Missing name in workspace at "/build/deps/www-yarn-modules", ignoring.
```
