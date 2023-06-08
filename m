From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: codium with cpptools and lldb gives errors in the output window for Extension Host.
Date: Thu, 08 Jun 2023 07:08:01 +0000
Message-ID: <235659.c1582005605@nixpkgs.nixlore.dev>
In-Reply-To: <235659@nixpkgs.nixlore.dev>
References: <235659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235659#issuecomment-1582005605
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I don't maintain these extensions, but just to make sure are you getting these extensions from Nixpkgs or from the third-party [nix-vscode-extensions](https://github.com/nix-community/nix-vscode-extensions)? I have the impression that nix-vscode-extensions is there because 90%+ extensions can be auto generated and packaged but this is probably not the case for [cpptools](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools), [vscode-lldb](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb), which needs a number of patching :thinking:
