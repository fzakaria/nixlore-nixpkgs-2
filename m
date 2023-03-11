From: "elzorrorebelde" <elzorrorebelde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notion app use incorrect font to display text
Date: Sat, 11 Mar 2023 22:08:58 +0000
Message-ID: <218733.c1465034866@nixpkgs.nixlore.dev>
In-Reply-To: <218733@nixpkgs.nixlore.dev>
References: <218733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218733#issuecomment-1465034866
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remove the Octicons font from my system, things don't get better:

![notion-app-enhanced showing glyphs](https://user-images.githubusercontent.com/1055216/224513473-2f84adaf-f77e-4613-86b4-3090f610fdf3.png)

Running the app again with `LC_ALL=C` does nothing either (see attached file [notion-app-enhanced.log](https://github.com/NixOS/nixpkgs/files/10949549/notion-app-enhanced.log) for more).
