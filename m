From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: move license files to the proper folder
Date: Wed, 05 Oct 2022 14:05:45 +0000
Message-ID: <194061.c1268483757@nixpkgs.nixlore.dev>
In-Reply-To: <194061@nixpkgs.nixlore.dev>
References: <194061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194061#issuecomment-1268483757
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the `dotnet` binary: I still have to test if it doesnt break the package. I'm in favor of leaving it, since it will only cause conflicts with other dotnet versions, and in that case the user should use `combinePackages`, as explained in the docs.
