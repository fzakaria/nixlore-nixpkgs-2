From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresml: init at 2.5.1
Date: Sun, 23 Apr 2023 23:53:04 +0000
Message-ID: <227858.c1519198796@nixpkgs.nixlore.dev>
In-Reply-To: <227858@nixpkgs.nixlore.dev>
References: <227858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227858#issuecomment-1519198796
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently doesn't compile because of some missing symbols on lightgbm-sys. I'm guessing the c++ dependency needs to be packaged first and added as a nativebuildinput, I will test again once I get the c++ dependency merged.
