From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: error: value is null while a Boolean was expected
Date: Tue, 30 May 2023 09:32:20 +0000
Message-ID: <234948.c1568108560@nixpkgs.nixlore.dev>
In-Reply-To: <234948@nixpkgs.nixlore.dev>
References: <234948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234948#issuecomment-1568108560
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, `toString null == ""`. 4431bab seems to be the fix to the error introduced in 4b94ae4.
