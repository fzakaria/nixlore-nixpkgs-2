From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: substituteStream: deprecate `--replace` in favor of `--replace-{fail,warn,quiet}`
Date: Tue, 31 Oct 2023 06:44:11 +0000
Message-ID: <260776.c1786543300@nixpkgs.nixlore.dev>
In-Reply-To: <260776@nixpkgs.nixlore.dev>
References: <260776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260776#issuecomment-1786543300
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'd like to see replace being stricter in the future, but it might be a bit of a hassle for external nixpkgs users. I do like the idea of this though. Why is quiet added? Presumably you want some feedback on whether your command does something, or what use case do you have for quiet? (I see some value, but there's also a chance it'll be used more than needed, I feel)
