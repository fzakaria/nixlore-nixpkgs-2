From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundler warns about non-writable files when in bundlerEnv
Date: Fri, 23 Oct 2020 17:23:27 +0000
Message-ID: <101479.c715472287@nixpkgs.nixlore.dev>
In-Reply-To: <101479@nixpkgs.nixlore.dev>
References: <101479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101479#issuecomment-715472287
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit this too. It looks like we should patch bundler to check if we are in a bundlerEnv, and silence this warning.
