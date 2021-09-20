From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't install vscode
Date: Mon, 20 Sep 2021 22:16:22 +0000
Message-ID: <138729.c923375961@nixpkgs.nixlore.dev>
In-Reply-To: <138729@nixpkgs.nixlore.dev>
References: <138729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138729#issuecomment-923375961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path resources/app/node_modules.asar does not exist. This is pretty easy to filter out of the error message but why it is missing is the million dollar question.

To fix that build with -K and inspect the output where the directory is that it is searching for. I will try to take a look at this later.
