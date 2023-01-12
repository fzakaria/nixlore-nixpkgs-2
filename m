From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [rose-pine-gtk] unstable-2021-02-22 -> unstable-2022-09-01 (new variants)
Date: Thu, 12 Jan 2023 12:57:45 +0000
Message-ID: <208903.c1380298828@nixpkgs.nixlore.dev>
In-Reply-To: <208903@nixpkgs.nixlore.dev>
References: <208903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208903#issuecomment-1380298828
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree the discoverability is poor, the existing pattern is to combine them all into one package and let the user pick the variant from there. For example, both Ayu and Catppuccin GTK themes combine multiple variants into one package. In fact, I am not seeing any other theme that splits variants at the package boundary.

I would recommend refactoring this to put them all in one package.
