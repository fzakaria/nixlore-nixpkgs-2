From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Tue, 29 Mar 2022 08:25:27 +0000
Message-ID: <161570.c1081577562@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1081577562
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time I did not want to separate into a `checkNativeBuildInputs` (just enabling `strictDeps` was already quite the effort). By now, I think we should go that way. It's quite some work, updating all Python expressions, but it is fairly simple. Who knows, maybe someone knows how to automate it. It's primarily moving `pytestCheckHook` from `checkInputs` to `checkNativeInputs`, though there are some other packages as well.
