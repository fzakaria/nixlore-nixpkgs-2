From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Fri, 19 Feb 2021 12:37:08 +0000
Message-ID: <113280.c782048824@nixpkgs.nixlore.dev>
In-Reply-To: <113280@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#issuecomment-782048824
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also need to make sure that the other shell scripts are called relative to the first file, not relative to the working directory. Or maybe it's OK to use relative paths here as long as it's mentioned in the Wiki and the script itself
