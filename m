From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not obvious how to remove nano
Date: Fri, 14 Oct 2022 07:26:44 +0000
Message-ID: <195795.c1278598244@nixpkgs.nixlore.dev>
In-Reply-To: <195795@nixpkgs.nixlore.dev>
References: <195795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195795#issuecomment-1278598244
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we move nano out of defaultPackages entirely, and instead have a `programs.nano.enable` that defaults to `true`?
