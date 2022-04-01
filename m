From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: print the time the phase took if it was longer than 30s
Date: Fri, 01 Apr 2022 15:51:11 +0000
Message-ID: <166827.c1086069664@nixpkgs.nixlore.dev>
In-Reply-To: <166827@nixpkgs.nixlore.dev>
References: <166827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166827#issuecomment-1086069664
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it intended that there's newlines?

```
gettext> configurePhase completed in 1 minutes
gettext> 41 seconds
```

Seems to work though, so that's already looking good. Implementation seems quite straightforward to me.
