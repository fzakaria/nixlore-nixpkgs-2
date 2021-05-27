From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Thu, 27 May 2021 20:41:15 +0000
Message-ID: <121583.c849927249@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-849927249
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My expectations were:
* Have one nix file per registry containing all it's extensions.
* Importing extensions would be done as: `with registryAlias; [ ext_name ];`
  * How extensions should be processed / downloaded, varies per registry.
  * Question: Which output it should have? How it would be processed? How do you view this?
    * Options: Offer full URL to download or wrap output into some function that outputs the correct download location for extensions. Beyond the URL is there some other meaningful difference between registries regarding the output required for extension?
* `useMSMktplc = true;` deemed unnecessary.
* new PR goal: `vscode-extensions: support multiple extension registries`

Makes sense? Thoughts? Am I overlooking something?
