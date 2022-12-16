From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 5.4.2753.47 -> 5.6.2867.36
Date: Fri, 16 Dec 2022 14:36:46 +0000
Message-ID: <205198.c1354953767@nixpkgs.nixlore.dev>
In-Reply-To: <205198@nixpkgs.nixlore.dev>
References: <205198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205198#issuecomment-1354953767
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> added a flag to force the dark mode

I'm curious of the rationale behind introducing an extra flag instead of using `commandLineArgs` to add the flag should it be necessary. Assuming `forceDarkMode` is commonly used, is it better to append it to `commandLineArgs` to make it apply globally? The flag doesn't seem like it will get applied if it is launched using cli.
