From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: init at 0.0.1
Date: Tue, 04 Jan 2022 22:52:19 +0000
Message-ID: <153496.c1005230340@nixpkgs.nixlore.dev>
In-Reply-To: <153496@nixpkgs.nixlore.dev>
References: <153496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153496#issuecomment-1005230340
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the example from README:

```
$ obb -e '(-> (js/Application "Safari") (.-documents) (aget 0) (.url))'
https://www.apple.com/
```

Seems to work fine.
