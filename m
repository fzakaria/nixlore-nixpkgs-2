From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add 6 vscode extensions
Date: Sun, 23 Apr 2023 04:15:03 +0000
Message-ID: <227581.r1396834553@nixpkgs.nixlore.dev>
In-Reply-To: <227581@nixpkgs.nixlore.dev>
References: <227581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227581#pullrequestreview-1396834553
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm sorry, no.

Could you please try to be more consistent in the way you write description for the **6 extensions** (not 5) you're trying to add ?

E.g.: try to write `vscode` in the same way everywhere. In one of them you write `vscode`, in another one `Visual Studio Code`... Do you follow me? These descriptions will end up on https://search.nixos.org, it is important to be consistent and regular.

Here are the 6 descriptions, none of them match a common pattern:

- `description = "Multilingual, Offline and Lightweight Spellchecker for Visual Studio Code";`
- `description  = "A Visual Studio Code purely hover translation extension";`
- `description   = "A vscode extension of using chinese-english dictonary in right-click menu";`
- `description   = "A VSCode Extension to using google translateion to helping you quickly translate text right in your code rocket";`
- `description = "A vscode-extension showing the translateion of the word you mouse hover";`
- `description = "VSCode Dictionary Completion Extension";`

Can you please rephrase correctly the `description`  attributes as suggested in [a previous comment](https://github.com/NixOS/nixpkgs/pull/227581#issuecomment-1518685870) and make sure code alignment is consistent (`the equals signs`), throughout your changes in this PR.
