From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XcodeGen
Date: Mon, 01 Apr 2024 17:18:54 +0000
Message-ID: <208816.c2030188345@nixpkgs.nixlore.dev>
In-Reply-To: <208816@nixpkgs.nixlore.dev>
References: <208816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208816#issuecomment-2030188345
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @squirmy , thank you so much for sharing these information for me.

> Your flake doesn't support aarch64-darwin
> but In the future I'd be happy to test it out on ARM if you've not got access to that.

Well that's a bit interesting to me, because the only mac I have is on M2, and I have no access to x86 macs :) I assume that declaring `platforms = platforms.darwin;` at https://github.com/Endle/nur-packages/blob/master/pkgs/xcodegen/default.nix#L59C5-L59C34 should make it work for both aarch64 and x86_64? Please let me know if I'm wrong.

> Use swift and swiftpm as nativeBuildInputs
Thank you again for sharing it. It is very helpful to me. Would you like to
1) Copy the code from https://github.com/Endle/nur-packages/blob/master/pkgs/xcodegen/default.nix to your own NUR, or
2) Make a PR to it, or
3) Wait for me to edit my nix file
