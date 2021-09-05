From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Sun, 05 Sep 2021 16:33:36 +0000
Message-ID: <116493.c913186324@nixpkgs.nixlore.dev>
In-Reply-To: <116493@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#issuecomment-913186324
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Could you clarify how an add-on is meant to be enabled (after this change)? I have tried for example
```
 nixpkgs.config = {
    kodi.inputstream-adaptive = true;
  };
```
but this appears to have no effect.
