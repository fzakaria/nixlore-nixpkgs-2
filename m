From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssmtp: authPassFile not working
Date: Wed, 02 Dec 2020 13:57:10 +0000
Message-ID: <104502.c737245629@nixpkgs.nixlore.dev>
In-Reply-To: <104502@nixpkgs.nixlore.dev>
References: <104502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104502#issuecomment-737245629
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ensured that the password do not contains a leading space or carriage return.

Make sure that it doesn't have a __trailing__ `\n` either.
Editors like vim tend to insert one by default.
