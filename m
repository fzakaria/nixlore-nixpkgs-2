From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server: remove
Date: Fri, 17 Feb 2023 04:42:01 +0000
Message-ID: <209586.c1434094343@nixpkgs.nixlore.dev>
In-Reply-To: <209586@nixpkgs.nixlore.dev>
References: <209586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209586#issuecomment-1434094343
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't disagree about the unmaintainedness, and if we're trying to get rid of the old dotnet in Nixpkgs then sounds fine to me. 

But it's worth pointing out that the two are not interchangeable, and the Microsoft one presents a superior experience in some ways. You should definitely remove the alias from this PR, not least because there are implementation-specific configuration options you can pass and it would be very confusing to any users who are doing that if the backend implementation was completely swapped out.
