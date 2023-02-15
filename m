From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cppcheck: 2.9.3 -> 2.10"
Date: Wed, 15 Feb 2023 20:38:11 +0000
Message-ID: <216118.c1431999205@nixpkgs.nixlore.dev>
In-Reply-To: <216118@nixpkgs.nixlore.dev>
References: <216118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216118#issuecomment-1431999205
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 No, it was the cppcheck package itself that was broken. Something changed in the 2.10 version of cppcheck that will require a bit of extra work in the cppcheck package. See #215462 for a bit more. I'll have a look at fixing it so that we can move it back to 2.10.
