From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: update_installed_exts.sh generates invalid hashes
Date: Thu, 26 Jan 2023 08:41:23 +0000
Message-ID: <197682.c1404696856@nixpkgs.nixlore.dev>
In-Reply-To: <197682@nixpkgs.nixlore.dev>
References: <197682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197682#issuecomment-1404696856
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kulabun @icyrockcom
~~I also ran into this issue. Instead of finding the latest version from the url first, I use the version from the unzipped extension and just replace `latest` with that version:~~

~~https://github.com/tricktron/my-system-configs/blob/d7722c236668cdffab91883c8bd6a2d72001d125/apps/default.nix#L42~~

~~The architecture is not considered at all but so far it is working.~~

Edit: I still got non-determinstic hashes with the above approach. So I also used the solution from @kulabun to get the exact
url: https://github.com/tricktron/my-system-configs/blob/9227620913b8ecee917ee4624a685cbd5c4a3c5c/apps/default.nix#L51-L57
