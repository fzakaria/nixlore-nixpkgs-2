From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm17-ce: it's not possible to install graalvm components
Date: Fri, 20 Jan 2023 11:28:36 +0000
Message-ID: <202336.c1398252395@nixpkgs.nixlore.dev>
In-Reply-To: <202336@nixpkgs.nixlore.dev>
References: <202336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202336#issuecomment-1398252395
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take a look at https://github.com/NixOS/nixpkgs/pull/209060
You can then generate your own `graalvm11-ce-sources.json` with the js product and add it to `sourcesPath` in `mkGraal`
