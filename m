From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Thu, 27 May 2021 16:14:23 +0000
Message-ID: <113280.c849762840@nixpkgs.nixlore.dev>
In-Reply-To: <113280@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#issuecomment-849762840
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I renamed the attribute that was sort of shadowing the package and I also added a paragraph about your FHS changes. It's somewhat duplicated from the Wiki but I'm in general unsure what goes where with regards to Wiki and the official documentation.

i also rearranged some headings to make the different modes of operation a bit more clear. You can ultimately use Nix or the VSC UI and I think that's gonna be the most important question people have, so it should be easy to find.
