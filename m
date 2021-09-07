From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cocoapods broken due to wrong platform
Date: Tue, 07 Sep 2021 10:38:32 +0000
Message-ID: <136971.c914194367@nixpkgs.nixlore.dev>
In-Reply-To: <136971@nixpkgs.nixlore.dev>
References: <136971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136971#issuecomment-914194367
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe if we want to retain the previous value the correct line would be:
```
bundler lock --add-platform ruby
```
But not sure if that would work.
