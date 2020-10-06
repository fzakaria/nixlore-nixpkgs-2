From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] wordpress: 5.3.4 -> 5.5.1
Date: Tue, 06 Oct 2020 20:37:34 +0000
Message-ID: <99896.c704538944@nixpkgs.nixlore.dev>
In-Reply-To: <99896@nixpkgs.nixlore.dev>
References: <99896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99896#issuecomment-704538944
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan I'm not in the position to make such decisions the problem is just that [Wordpress officially](https://codex.wordpress.org/Supported_Versions) says that other versions are not supported. ~~I understand that all the CVEs in the issues have explicitly mentioned that the vulnerability is also fixed in 5.3.4.~~ They also say "There are no fixed period of support nor Long Term Support (LTS) version such as Ubuntu's. None of these are safe to use, except the latest series, which is actively maintained. ". So I personally would like to update but I don't want to make that decision myself.

Edit: I think all currently known CVEs are fixed in 5.3.4 so this is not urgent. So this is more of a discussion for now.
