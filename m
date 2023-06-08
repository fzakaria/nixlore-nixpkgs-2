From: "mohnishkodnani" <mohnishkodnani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: codium with cpptools and lldb gives errors in the output window for Extension Host.
Date: Thu, 08 Jun 2023 15:23:49 +0000
Message-ID: <235659.c1582812710@nixpkgs.nixlore.dev>
In-Reply-To: <235659@nixpkgs.nixlore.dev>
References: <235659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235659#issuecomment-1582812710
X-GitHub-Login: mohnishkodnani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried both and on Mac and my Linux box with similar results where on
Linux the EACESS error is happening under my home folder
/home/mk/.vscode-oss/extensions...
And in MAC  it's under the nix store as highlighted here.

On Thu, Jun 8, 2023, 00:08 Bobby Rong ***@***.***> wrote:

> Hi, I don't maintain these extensions, but just to make sure are you
> getting these extensions from Nixpkgs or from the third-party
> nix-vscode-extensions
> <https://github.com/nix-community/nix-vscode-extensions>? I have the
> impression that nix-vscode-extensions is there because 90%+ extensions can
> be auto generated and packaged but this is probably not the case for
> cpptools
> <https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools>,
> vscode-lldb
> <https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb>,
> which needs a number of patching 🤔
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/235659#issuecomment-1582005605>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABW4SVGQVI2VP77YUXAQSM3XKF25ZANCNFSM6AAAAAAYY2RUAA>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
