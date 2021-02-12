From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-20.09 AMI ignores user-data
Date: Fri, 12 Feb 2021 02:27:01 +0000
Message-ID: <112354.c777927161@nixpkgs.nixlore.dev>
In-Reply-To: <112354@nixpkgs.nixlore.dev>
References: <112354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112354#issuecomment-777927161
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As you found, it simply sources the user_data and expects it to be a shell script.

Incidentally, would https://github.com/NixOS/nixpkgs/pull/67345 mean this use case wouldn't require a custom AMI?
