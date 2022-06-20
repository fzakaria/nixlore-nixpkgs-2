From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omnisharp-roslyn: use buildDotnetModules
Date: Mon, 20 Jun 2022 16:58:43 +0000
Message-ID: <178004.r1012556228@nixpkgs.nixlore.dev>
In-Reply-To: <178004@nixpkgs.nixlore.dev>
References: <178004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178004#pullrequestreview-1012556228
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for these changes, this is looking great. It's really nice to see some more packages being converted to `buildDotnetModule`. I also had no idea about `srcsOnly`, it definitely seems like a very clean solution for the custom nuget sources :blush:

After running nixpkgs-review on this I noticed `openvino` and its python modules fail to build, although I dont think those are regressions caused by this PR. If you could confirm thats the case and resolve the conflicts I'll gladly merge this :)

Also, could you squash the `omnisharp-dotnet: use buildDotnetModule` and `omnisharp-rosylin: add mdarocha to maintainers` commits? `build-dotnet-module` -> `buildDotnetModule` for https://github.com/NixOS/nixpkgs/pull/178004/commits/70b863f0ef933e702215c38926026c2c75c577f3 is also a bit more consistent with the previous commit descriptions.
