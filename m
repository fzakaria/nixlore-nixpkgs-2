From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpcbind service fails breaking some tests
Date: Fri, 07 Apr 2023 16:10:16 +0000
Message-ID: <175339.c1500425014@nixpkgs.nixlore.dev>
In-Reply-To: <175339@nixpkgs.nixlore.dev>
References: <175339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175339#issuecomment-1500425014
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm feeling pretty confident that #202245 fixed the rpcbind problem - are there any nixosTests that should be re-enabled now that rpcbind reliably runs? I looked around for disabled tests but am not sure where those might live, if any are still disabled. Otherwise, I think we can close this :crossed_fingers:
