From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains JDK does not support JCEF
Date: Tue, 19 Jul 2022 12:18:32 +0000
Message-ID: <160468.c1188981746@nixpkgs.nixlore.dev>
In-Reply-To: <160468@nixpkgs.nixlore.dev>
References: <160468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160468#issuecomment-1188981746
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DAlperin I think someone just needs to open a PR for it 😄 You are talking about the patched binaries? I never got the build from source to work.

I'm not sure if nixpkgs wants more haphazardly patched binary packages though, it would be much better to figure out the build.
Also, the fixups I added are a result of trial and error basically and I don't feel like I understand it enough to maintain it.
Lastly, JetBrains Runtime 17 is not officially released as far as I understand, so it might be better to just add 11. The derivation seems to work for 11 by just updating the source, but there are probably some libraries extraneous or missing.

Maybe I can make an overlay repo making it easier to consume in the meantime?
@edwtjo is listed as the maintainer of jetbrains-jdk, maybe he can chime in.
