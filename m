From: "ramesh45345" <ramesh45345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs and vscodium-fhs crash on execution for non-NixOS
Date: Wed, 13 Apr 2022 11:57:33 +0000
Message-ID: <168431.c1097965348@nixpkgs.nixlore.dev>
In-Reply-To: <168431@nixpkgs.nixlore.dev>
References: <168431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168431#issuecomment-1097965348
X-GitHub-Login: ramesh45345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion Thank you for your quick response!

Understood that this is probably not a common use case. Just to give some background of why I might want to do this, I run another immutable OS on most of my systems (Fedora Silverblue/Kinoite), so using Nix to install apps tends to be one easy avenue to not pollute the host OS. Since vscode tends to need lots of dev sdks (i.e. python, ruby, dotnet, etc), it is helpful to install them with vscode/codium to use them natively. As for why I didn't just use `vscodium`, rarer extensions may not be in the nixpkgs archive, and it may not be worth a maintainers time to add and maintain the rare extensions over time. Also, I could use Flatpak, but using SDKs with those editions of vscode/codium is somewhat rough (i.e. installing pip modules inside the flatpak would disappear over time). There are also other edge cases that make Flatpak less appealing (i.e. issues with system integration, git push/pull, etc).
