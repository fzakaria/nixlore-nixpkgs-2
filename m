From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk_7: 7.0.102 -> 7.0.201
Date: Sun, 12 Mar 2023 13:02:28 +0000
Message-ID: <219205.c1465193027@nixpkgs.nixlore.dev>
In-Reply-To: <219205@nixpkgs.nixlore.dev>
References: <219205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219205#issuecomment-1465193027
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for bumping BSMM deps btw. I happened to see this PR merged and made a TODO to check BSMM but you already took care of that :)
> 
> Feel free to ping me next time.

Do you know why this package requires manual dependency updates after dotnet update? The depedencies updated should be included implicitly by `buildDotnetModule`.
