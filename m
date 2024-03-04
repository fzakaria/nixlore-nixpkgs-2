From: "omajid" <omajid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 04 Mar 2024 14:43:04 +0000
Message-ID: <190129.c1976740552@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1976740552
X-GitHub-Login: omajid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood Yes, you are correct.

 For .NET 8 and earlier, only the 1xx band is available for source-building. The additional feature bands are there for non-source-build scenarios only (eg, Microsoft's binary-based build)  :disappointed:

Additional feature bands (8.0.2xx) will only be available for source-building in .NET 9 and later, where the source-build and non-source build systems essentially plan to converge.
