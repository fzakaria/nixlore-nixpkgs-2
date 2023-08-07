From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Mon, 07 Aug 2023 10:49:00 +0000
Message-ID: <237978.c1667629784@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1667629784
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viperML thanks for the link to your wrapper-manager. I tried but failed wrapping vscode the symlinkjoin way for reasons I don't understand. It might have something to do with the fact that I use my already modified VSCode derivation as `package` attribute in the `home-manager` module. But I am not sure. So I went for the easiest way I could come up with that worked.

@SebTM Yes, my ad-hoc solution will only work if the problem is solved by passing the `--disable-gpu` flag to the `code` binary. Also I noticed my problem is not limited to vscode, but it affects other electron apps attempting to run in Wayland. Like Discord or the Bitwarden desktop client in my case.

I assume we don't all share the same problem here.
