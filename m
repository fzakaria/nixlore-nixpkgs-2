From: "thrifty-txt" <thrifty-txt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-fhs: add lttng-ust to FHS env
Date: Tue, 01 Nov 2022 19:16:39 +0000
Message-ID: <197932.c1298995550@nixpkgs.nixlore.dev>
In-Reply-To: <197932@nixpkgs.nixlore.dev>
References: <197932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197932#issuecomment-1298995550
X-GitHub-Login: thrifty-txt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't know how FHS env should be prioritized in terms of dependencies - otherwise you might as well add the whole world but the change itself is fine.

An idea could be to add configuration options that add groups of libraries as dependencies. The groups could roughly correspond to the existing groups inside the comments for the dependencies right now: dotnet, mono, etc.
