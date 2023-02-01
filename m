From: "pluskal" <pluskal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jackett 0.20.2264 fails to build on nixos-22.11
Date: Wed, 01 Feb 2023 14:44:59 +0000
Message-ID: <213971.c1412176150@nixpkgs.nixlore.dev>
In-Reply-To: <213971@nixpkgs.nixlore.dev>
References: <213971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213971#issuecomment-1412176150
X-GitHub-Login: pluskal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is in the Jackett tests. They depend on the current year.

https://github.com/Jackett/Jackett/commits/master/src/Jackett.Test/Common/Utils/DateTimeUtilTests.cs
