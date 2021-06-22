From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a way to reference NixOS options in CommonMark
Date: Tue, 22 Jun 2021 22:40:40 +0000
Message-ID: <127813.c866383957@nixpkgs.nixlore.dev>
In-Reply-To: <127813@nixpkgs.nixlore.dev>
References: <127813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127813#issuecomment-866383957
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The how likely depends on the specific implementation of markdown

I don't think it needs to be done at this layer. It can be a tool that takes HTML and returns HTML, for example.

> has one been chosen yet?

I'm developing a tool called [mmdoc](https://github.com/ryantm/mmdoc) that I'd like to use, but no, one has not been decided yet. Here is my [implementation of using mmdoc for the Nixpkgs Manual](https://github.com/NixOS/nixpkgs/pull/108063).
