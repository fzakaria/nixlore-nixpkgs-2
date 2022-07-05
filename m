From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Tue, 05 Jul 2022 15:50:36 +0000
Message-ID: <176661.c1175216848@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1175216848
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn and I were discussing this on Matrix this morning. It should, but buildGo118Module/Package will need some small changes to use the newer SDK. 

I was able to use [this patch][1] on top of the 11.0 SDK branch to build talosctl on x86_64-darwin. I assume other Go packages should also build, but I didn’t test them.

[1]: https://gist.github.com/reckenrode/6ece414820e3d70af07ee14824b4cd03
