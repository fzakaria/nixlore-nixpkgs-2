From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: generate vscode extensions
Date: Sat, 19 Feb 2022 23:48:57 +0000
Message-ID: <160978.c1046125981@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978#issuecomment-1046125981
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer is this something similar to what you had in mind in https://github.com/NixOS/nixpkgs/pull/157935#issuecomment-1028611808 ? For now I just made a generator, seems to work for the simple packages - if it looks alright, I'll move on to overriding the less simple ones.

Also I think I'll manually go through the generated code to revert any updates as I don't want to cause any more changes than needed here - actual updates can happen in a future PR.

And also, I hope Scala is OK :)
