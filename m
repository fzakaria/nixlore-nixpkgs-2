From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Sun, 19 Mar 2023 23:52:35 +0000
Message-ID: <191229.c1475439241@nixpkgs.nixlore.dev>
In-Reply-To: <191229@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#issuecomment-1475439241
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ofborg-eval failure is just due to “ This PR does not cleanly list package outputs after merging. ”, and not because the packages don’t evaluate.
> 
> ![Screenshot from 2023-03-18 23-59-09](https://user-images.githubusercontent.com/48802534/226144467-4109a996-6791-4463-a914-b72510e4a6bf.png)

Now we better understand this error breaks with CI. Eval was OK. But 'cleanly list package outputs' was not.
