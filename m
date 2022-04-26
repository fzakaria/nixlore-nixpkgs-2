From: "juliosueiras" <juliosueiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ue5: init at 5.0.1
Date: Tue, 26 Apr 2022 17:52:16 +0000
Message-ID: <170443.c1110086051@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443#issuecomment-1110086051
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones the _nugetDeps is from buildDotnetModule, since I tried using it, but the issue mostly boil down to two things 1) the nuget deps file will still need to be generated manually (even via buildDotnetModule) and 2) UE does the building of the UnrealBuildTool as part of the process, so doing it a second time doesn't make sense
