From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] abseil-cpp_202301: init at 20230125.3
Date: Mon, 05 Jun 2023 21:43:06 +0000
Message-ID: <231286.c1577514394@nixpkgs.nixlore.dev>
In-Reply-To: <231286@nixpkgs.nixlore.dev>
References: <231286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231286#issuecomment-1577514394
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we bump the default version? What is the outfall? We don't need another version if there would be no regressions.

Jan 2023 release is the first one to drop c++11 support and requires at least c++14.

June 2022 release notes:
> This will be the last release to support C++11. Future releases will require at least C++14.

I can test with the latest version as a default and maybe add deprecation warnings to the older versions? (Maybe keeping 2 versions supported: June 2022 for C++11 and the latest Jan 2023?)
