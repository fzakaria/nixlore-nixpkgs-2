From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airsonic: force use of jre8
Date: Mon, 03 May 2021 19:41:35 +0000
Message-ID: <121558.c831487538@nixpkgs.nixlore.dev>
In-Reply-To: <121558@nixpkgs.nixlore.dev>
References: <121558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121558#issuecomment-831487538
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's kind of an expected failure - we don't generally expect NixOS tests to work properly on darwin (which is why it's marked as a success anyway)
