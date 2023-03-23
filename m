From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Thu, 23 Mar 2023 16:05:44 +0000
Message-ID: <217205.c1481466663@nixpkgs.nixlore.dev>
In-Reply-To: <217205@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#issuecomment-1481466663
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should really remove the generic `shellInit` options, especially with more and more people wanting to run stuff like xonsh/nu/whatever other not-even-remotely-posix shell.
