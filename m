From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: naming issues: dotnet-sdk dotnet-runtime dotnet-aspnetcore
Date: Mon, 04 Dec 2023 19:32:04 +0000
Message-ID: <260915.c1839338732@nixpkgs.nixlore.dev>
In-Reply-To: <260915@nixpkgs.nixlore.dev>
References: <260915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260915#issuecomment-1839338732
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l3m I agree with you, adding only the `-lts` suffix seems like the most meaningful change here. We can also have `-current` for the latest .NET version, or we can agree to change the non-prefix version to the latest LTS whenever a new LTS releases (currently we mostly do it when ie. removing an EOL version)
